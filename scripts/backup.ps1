
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent

# PowerShell profile
Copy-Item $PROFILE `
    "$root\powershell\Microsoft.PowerShell_profile.ps1" -Force

# Oh My Posh theme
Copy-Item "$HOME\pure-custom.omp.json" `
    "$root\oh-my-posh\pure-custom.omp.json" -Force

# Windows Terminal settings
$terminalPaths = @(
    "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json"
    "$env:LOCALAPPDATA\Microsoft\Windows Terminal\settings.json"
)

$terminalSettings = $terminalPaths |
    Where-Object { Test-Path $_ } |
    Select-Object -First 1

if ($terminalSettings) {
    Copy-Item $terminalSettings `
        "$root\windows-terminal\settings.json" -Force
} else {
    Write-Warning "Windows Terminal settings not found."
}

Write-Host "Backup completed." -ForegroundColor Green

git -C $root status --short
