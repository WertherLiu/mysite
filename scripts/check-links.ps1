#requires -Version 7.0
param([Parameter(Mandatory)][string]$Build)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $Build).Path
$repo = Split-Path $PSScriptRoot -Parent
function Test-GeneratedLink([string]$target) {
    $url = [uri]::UnescapeDataString(($target -split '[?#]')[0])
    $path = Join-Path $root $url.TrimStart('/')
    if (Test-Path -LiteralPath $path -PathType Container) { $path = Join-Path $path 'index.html' }
    if (!(Test-Path -LiteralPath $path -PathType Leaf)) { throw "Missing generated page or media: $target" }
}
foreach ($page in @('index.html','en/index.html','study/index.html','en/study/index.html')) {
    $html = Get-Content -LiteralPath (Join-Path $root $page) -Raw
    foreach ($m in [regex]::Matches($html,'(?:href|src)="(/(?!/)[^"]*)"')) {
        Test-GeneratedLink $m.Groups[1].Value
    }
    if ($page -notlike '*study/index.html') { continue }
    $english = $page -eq 'en/study/index.html'
    $lang = if ($english) { 'en' } else { 'cn' }
    $prefix = if ($english) { '/en/study/' } else { '/study/' }
    $other = if ($english) { '/study/' } else { '/en/study/' }
    if (!$html.Contains('href="' + $other + '"')) { throw "Missing study language switch in $page" }
    $main = [regex]::Match($html, '(?s)<main\b.*?</main>').Value
    $links = @([regex]::Matches($main, 'href="(/[^"]+)"') | ForEach-Object { $_.Groups[1].Value })

    # Hugo's sitemaps include published notes but exclude legacy chapter redirects.
    [xml]$sitemap = Get-Content -LiteralPath (Join-Path $root "$lang/sitemap.xml") -Raw
    foreach ($entry in $sitemap.urlset.url) {
        $url = ([uri]$entry.loc).AbsolutePath
        if ($url.StartsWith($prefix) -and $url -ne $prefix -and @($links -ceq $url).Count -ne 1) {
            throw "Expected exactly one link to $url in $page"
        }
    }
    if ($english) {
        if ($links -cnotcontains '/books/monetary-economics/' -or $links -ccontains '/books/monetary-economics-zh/') {
            throw 'Check the English edition of Money and Banking in the English study index.'
        }
    } else {
        if ($links -ccontains '/books/monetary-economics/') { throw 'English edition belongs in the English study index.' }
        foreach ($subject in '数学','宏观经济学','微观经济学','计量经济学') {
            if (!$html.Contains('id="' + $subject + '"')) { throw "Missing section: $subject" }
        }
        foreach ($dir in Get-ChildItem -LiteralPath (Join-Path $repo 'books') -Directory) {
            if (!(Test-Path -LiteralPath (Join-Path $dir.FullName '_quarto.yml'))) { continue }
            $link = if ($dir.Name -eq 'monetary-economics') { '/books/monetary-economics-zh/' } else { "/books/$($dir.Name)/" }
            if ($links -cnotcontains $link) { throw "Missing book link: $link" }
        }
    }
}
foreach ($book in @('industrial-organization','financial-accounting')) {
    $map = if ($book -eq 'industrial-organization') { 'source-map.json' } else { 'migration.json' }
    $items = Get-Content -LiteralPath (Join-Path $repo "books/$book/$map") -Raw | ConvertFrom-Json
    foreach ($item in $items) {
        $chapter = "/books/$book/" + $item.chapter.Replace('.qmd','.html')
        Test-GeneratedLink $chapter
        $old = Join-Path $root "study/$($item.id)/index.html"
        if (!(Get-Content -LiteralPath $old -Raw).Contains('content="0;url=' + $chapter + '"')) { throw "Missing chapter redirect in $old" }
    }
}
foreach ($page in Get-ChildItem -LiteralPath $root -File -Recurse -Filter '*.html') {
    foreach ($m in [regex]::Matches([IO.File]::ReadAllText($page.FullName),'(?:href|src|poster)="(/(?:images?|videos)/[^"]+)"')) {
        Test-GeneratedLink $m.Groups[1].Value
    }
}
Write-Host 'Verified navigation, both study indexes, chapter redirects and local media.'
