#requires -Version 7.0
param([Parameter(Mandatory)][string]$Current)
$ErrorActionPreference = 'Stop'
$work = Get-Item -LiteralPath (Join-Path (Split-Path $PSScriptRoot -Parent) '.site-work') -Force
if ($work.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw 'Unexpected linked work directory.' }
$successful = (Resolve-Path -LiteralPath $Current).Path
if ((Split-Path $successful -Parent) -ne $work.FullName -or (Split-Path $successful -Leaf) -cnotmatch '^build-[0-9a-f]{32}$') { throw 'Invalid build path.' }
$older = Get-ChildItem -LiteralPath $work.FullName -Directory -Filter 'build-*' |
    Where-Object { $_.Name -cmatch '^build-[0-9a-f]{32}$' -and $_.FullName -ne $successful } |
    Sort-Object LastWriteTime -Descending | Select-Object -Skip 2
foreach ($dir in $older) {
    if ($dir.Attributes -band [IO.FileAttributes]::ReparsePoint) { continue }
    $target = (Resolve-Path -LiteralPath $dir.FullName).Path
    if ((Split-Path $target -Parent) -ne $work.FullName -or $target -ne $dir.FullName) { throw "Unsafe path: $target" }
    if (!(Test-Path -LiteralPath "$target/sitemap.xml" -PathType Leaf) -or !(Test-Path -LiteralPath "$target/index.html" -PathType Leaf)) { continue }
    $unsafe = Get-ChildItem -LiteralPath $target -Recurse -Force | Where-Object {
        ($_.Attributes -band [IO.FileAttributes]::ReparsePoint) -or $_.Name -eq 'previous-website-book' -or
        $_.Extension -in '.md','.qmd','.docx','.tex','.ps1','.py','.yml'
    } | Select-Object -First 1
    if (!$unsafe) { Remove-Item -LiteralPath $target -Force -Recurse }
}
