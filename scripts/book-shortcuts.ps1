#requires -Version 7.0
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$config = Get-Content -Raw -LiteralPath (Join-Path $root 'books.local.json') | ConvertFrom-Json -AsHashtable
$shell = New-Object -ComObject WScript.Shell
foreach ($id in $config.Keys) {
    if ($id -cnotmatch '^[a-z0-9]+(-[a-z0-9]+)*$') { throw "Invalid id: $id" }
    $dir = (Resolve-Path -LiteralPath $config[$id].source).Path
    if (!(Test-Path -LiteralPath (Join-Path $dir '_quarto.yml') -PathType Leaf)) { throw "Missing project: $id" }
    $file = Join-Path $root "books/$id.lnk"
    $link = $shell.CreateShortcut($file)
    if ((Test-Path -LiteralPath $file) -and $link.TargetPath -ne $dir) { throw "Check existing shortcut: $file" }
    $link.TargetPath = $dir
    $link.Description = $config[$id].title
    $link.Save()
    if ($shell.CreateShortcut($file).TargetPath -ne $dir) { throw "Shortcut verification failed: $id" }
    Write-Host "Verified $id"
}
