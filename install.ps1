# Claude Code グローバル設定を ~/.claude/ に導入する (Windows / PowerShell)
$ErrorActionPreference = "Stop"

$src = $PSScriptRoot
$dest = Join-Path $env:USERPROFILE ".claude"

if (-not (Test-Path $dest)) {
    New-Item -ItemType Directory -Path $dest | Out-Null
    Write-Host "Created $dest"
}

foreach ($f in @("CLAUDE.md", "settings.json")) {
    $target = Join-Path $dest $f
    if (Test-Path $target) {
        $backup = "$target.bak"
        Copy-Item $target $backup -Force
        Write-Host "Backed up existing $f -> $f.bak"
    }
    Copy-Item (Join-Path $src $f) $target -Force
    Write-Host "Installed $f -> $target"
}

Write-Host "Done. Restart Claude Code (or open /hooks once) to reload settings."
