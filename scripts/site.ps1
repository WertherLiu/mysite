#requires -Version 7.0
[CmdletBinding()]
param(
    [ValidateSet('Check', 'Preview', 'Publish', 'Sync')]
    [string]$Action = 'Check',
    [string[]]$Paths = @(),
    [string]$Message,
    [switch]$Full,
    [ValidateRange(1024, 65535)]
    [int]$Port = 1313
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path $PSScriptRoot -Parent

function Invoke-Git {
    & git @args
    if ($LASTEXITCODE -ne 0) { throw "Git failed (exit $LASTEXITCODE)." }
}

function Sync-Main {
    if ((Invoke-Git branch --show-current) -ne 'main') { throw 'Sync expects main.' }
    Invoke-Git fetch --no-tags --no-recurse-submodules origin main
    $ahead, $behind = (Invoke-Git rev-list --left-right --count HEAD...origin/main) -split '\s+'
    if ($ahead -ne '0') { throw "Review $ahead unpushed commit(s) before syncing." }

    $theme = 'themes/hugo-ht'
    $updateTheme = !(Test-Path -LiteralPath "$theme/.git")
    if ($behind -ne '0') {
        $local = @(Invoke-Git -c core.quotepath=false status --porcelain --no-renames -uall)
        $incoming = @(Invoke-Git -c core.quotepath=false diff --name-only --no-renames HEAD origin/main)
        foreach ($entry in $local) {
            $path = $entry.Substring(3)
            if ($entry[0] -notin ' ', '?' -or $path -in $incoming) {
                throw "Review staged or overlapping local change before syncing: $path"
            }
            Write-Host "Keeping local change: $path"
        }
        $updateTheme = $updateTheme -or $theme -in $incoming
        Invoke-Git merge --ff-only --no-overwrite-ignore --no-stat origin/main
    }
    if ($updateTheme -and (Invoke-Git ls-files -- $theme)) {
        Invoke-Git submodule update --init -- $theme
    }
    $head, $remote = Invoke-Git rev-parse HEAD origin/main
    if ($head -ne $remote) { throw 'Sync incomplete: main differs from origin/main.' }
    Write-Host "Synced main: $head ($behind incoming commit(s))"
}

function Get-FullCheckReason([string[]]$Changes) {
    if ($Full) { return 'explicit -Full' }
    $books = $null
    foreach ($entry in $Changes) {
        $path = $entry.Substring(3)
        if ($path -match '^(?:static/)?books/[^/]+/') {
            $book = $Matches[0].TrimEnd('/')
            if ($null -eq $books) { $books = @(Invoke-Git ls-tree -d --name-only HEAD -- books/ static/books/) }
            if ($book -cnotin $books) { return "new book: $book" }
            if ($path -match '^books/.+/(migration|source-map)\.json$') { return "migration: $path" }
            if ($entry[1] -eq 'D' -and $path -match '\.(qmd|html)$') { return "removed page: $path" }
            continue
        }
        if ($entry[1] -eq 'D') { return "deleted or moved: $path" }
        if ($path -match '^content/.+\.md$' -and $path -notmatch '/(_index\.md$|archive/)') { continue }
        if ($path -match '^(static/(images|videos)/|README\.md$|AGENTS\.md$|scripts/)') { continue }
        return "structure or site files: $path"
    }
    # New posts have no tracked diff. Changes to existing routes need the full build.
    if ($Changes -match '^ M content/') {
        $diff = Invoke-Git diff --no-ext-diff --unified=0 HEAD -- content/
        if ($diff -match '^[+-](slug|url|aliases|date|type|layout|permalink)\s*[:=]') {
            return 'changed URL or page metadata'
        }
    }
}

function Test-ContentChanges([string[]]$Changed) {
    if (!($Changed -match '^content/')) { return }
    # Resolve real Hugo URLs (including drafts) without rendering or copying static files.
    $gitInfo = $env:HUGO_ENABLEGITINFO
    try {
        $env:HUGO_ENABLEGITINFO = 'false'
        $pages = @(hugo list all --noBuildLock | ConvertFrom-Csv)
        if ($LASTEXITCODE -ne 0 -or !$pages.Count) { throw 'Hugo content listing failed.' }
    } finally { $env:HUGO_ENABLEGITINFO = $gitInfo }
    foreach ($group in ($pages | Group-Object permalink)) {
        if ($group.Count -gt 1) { throw "Duplicate URL: $($group.Name) in $($group.Group.path -join ', ')" }
    }
    foreach ($map in 'books/industrial-organization/source-map.json','books/financial-accounting/migration.json') {
        $entries = Get-Content -LiteralPath $map -Raw | ConvertFrom-Json
        foreach ($entry in $entries) {
            $legacy = "/study/$($entry.id)/"
            if ($pages.permalink -like "*/study/$($entry.id)/") { throw "Reserved chapter URL: $legacy" }
        }
    }
    foreach ($path in $Changed) {
        if ($path -notmatch '^content/.+\.md$' -or !(Test-Path -LiteralPath $path)) { continue }
        $page = $pages | Where-Object { $_.path.Replace('\','/') -eq $path }
        if ($page) { Write-Host "Page: $($page.permalink) (draft=$($page.draft))" }
        $body = Get-Content -LiteralPath $path -Raw
        foreach ($match in [regex]::Matches($body, '(?:\(|["''])(/(?:images?|videos)/[^"''?#)\s]+)')) {
            $media = [uri]::UnescapeDataString($match.Groups[1].Value) -replace '^/image/', '/images/'
            if (!(Test-Path -LiteralPath "static$media" -PathType Leaf)) { throw "Missing media in ${path}: $media" }
        }
    }
}

function Test-Site {
    $destination = Join-Path $repoRoot ('.site-work/build-' + [guid]::NewGuid().ToString('N'))
    & hugo --printPathWarnings --panicOnWarning --destination $destination --cacheDir (Join-Path $repoRoot '.site-work/hugo-cache')
    if ($LASTEXITCODE -ne 0) { throw 'Hugo build failed; nothing will be committed or pushed.' }
    if (-not (Test-Path -LiteralPath (Join-Path $destination 'index.html'))) {
        throw 'Hugo did not produce index.html.'
    }
    & "$PSScriptRoot/check-links.ps1" -Build $destination
    Write-Host "Build passed: $destination"
    & "$PSScriptRoot/clean-builds.ps1" -Current $destination
}

Push-Location $repoRoot
try {
    if ($Action -eq 'Sync') {
        Sync-Main
        if ($Full) { Test-Site }
    } elseif ($Action -eq 'Check') {
        Test-Site
    } elseif ($Action -eq 'Preview') {
        Write-Host "Preview: http://localhost:$Port/ (includes drafts; Ctrl+C to stop)"
        & hugo server --bind 127.0.0.1 --port $Port --buildDrafts --disableFastRender --cacheDir (Join-Path $repoRoot '.site-work/hugo-cache')
        if ($LASTEXITCODE -ne 0) { throw 'Hugo preview stopped with an error.' }
    } else {
        if (-not $Paths.Count -or [string]::IsNullOrWhiteSpace($Message)) {
            throw 'Publish requires explicit -Paths and a -Message describing the reviewed changes.'
        }
        $branch = (Invoke-Git branch --show-current).Trim()
        if ($branch -ne 'main') { throw "Publish expects main; current branch is '$branch'." }
        $changes = @(Invoke-Git -c core.quotepath=false status --porcelain --no-renames -uall)
        if ($changes | Where-Object { $_[0] -notin ' ', '?' }) {
            throw 'There are already staged changes. Review them before running Publish.'
        }
        $selected = @(foreach ($path in $Paths) {
            if ($path -match '[*?\[\]]') { throw 'Use literal file/directory paths, not wildcards.' }
            $absolute = [IO.Path]::GetFullPath($path, $repoRoot)
            if (-not $absolute.StartsWith($repoRoot + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)) {
                throw "Path must be inside this repository: $path"
            }
            $relative = [IO.Path]::GetRelativePath($repoRoot, $absolute).Replace('\', '/').TrimEnd('/')
            if ($relative -match '^(\.git|\.site-work|public)(/|$)') { throw "Not a publishable source path: $path" }
            $relative
        })
        $changed = @($changes | ForEach-Object { $_.Substring(3) })
        if (-not $changed.Count) { throw 'No local changes to publish.' }
        foreach ($item in $changed) {
            if ($item -match '\.lnk$|^books\.local\.json$') { throw "Private local file: $item" }
            $included = @($selected | Where-Object { $item -ceq $_ -or $item.StartsWith($_ + '/', [StringComparison]::Ordinal) })
            if (-not $included.Count) {
                throw "Unselected change exists: $item. Review it before publishing; no automatic staging of unrelated work."
            }
        }
        Invoke-Git fetch --no-tags --no-recurse-submodules origin main
        $localHead, $remoteHead = Invoke-Git rev-parse HEAD refs/remotes/origin/main
        if ($localHead -ne $remoteHead) {
            throw 'Local main differs from origin/main. Review incoming/unpushed commits before publishing.'
        }
        $reason = Get-FullCheckReason $changes
        Test-ContentChanges $changed
        if ($reason) {
            Write-Host "Full publish check: $reason"
            Test-Site
        } else {
            Write-Host 'Quick publish check passed.'
        }
        Write-Host 'Publishing these reviewed changes:'
        $changed | ForEach-Object { Write-Host "  $_" }
        Invoke-Git --literal-pathspecs add '--' @changed
        Invoke-Git commit -m $Message
        Invoke-Git push origin HEAD:main
        $commit = Invoke-Git rev-parse HEAD
        Write-Host "Pushed commit: $commit"
        Write-Host 'GitHub push succeeded. Cloudflare deployment is a separate step; inspect this commit before reporting the site live.'
    }
} finally {
    Pop-Location
}
