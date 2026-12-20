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
foreach ($page in @('index.html','en/index.html','study/index.html')) {
    $html = Get-Content -LiteralPath (Join-Path $root $page) -Raw
    foreach ($m in [regex]::Matches($html,'(?:href|src)="(/(?!/)[^"]*)"')) {
        Test-GeneratedLink $m.Groups[1].Value
    }
    if ($page -eq 'study/index.html') {
        foreach ($subject in '数学','宏观经济学','微观经济学','计量经济学') {
            if (!$html.Contains('id="' + $subject + '"')) { throw "Missing section: $subject" }
        }
        foreach ($dir in Get-ChildItem -LiteralPath (Join-Path $repo 'books') -Directory) {
            if (!(Test-Path -LiteralPath (Join-Path $dir.FullName '_quarto.yml'))) { continue }
            $link = "/books/$($dir.Name)/"
            if (!$html.Contains('href="' + $link + '"')) { throw "Missing book link: $link" }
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
Write-Host 'Verified navigation, study index, chapter redirects and local media.'
