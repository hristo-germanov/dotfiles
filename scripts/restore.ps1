
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$timestamp = Get-Date -Format "yyyyMMdd-HHmmss"

function Restore-Config {
    param(
        [string]$Source,
        [string]$Destination
    )

    if (!(Test-Path $Source)) {
        throw "Source not found: $Source"
    }

    $parent = Split-Path $Destination -Parent
    New-Item -ItemType Directory -Path $parent -Force | Out-Null

    if (Test-Path $Destination) {
        Copy-Item $Destination "$Destination.bak-$timestamp"
    }

    Copy-Item $Source $Destination -Force
}

# PowerShell profile
Restore-Config `
    "$root\powershell\Microsoft.PowerShell_profile.ps1" `
    $PROFILE

# Oh My Posh
Restore-Config `
    "$root\oh-my-posh\pure-custom.omp.json" `
    "$HOME\pure-custom.omp.json"

# Windows Terminal
$terminalPaths = @(
    "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json"
    "$env:LOCALAPPDATA\Microsoft\Windows Terminal\settings.json"
)

$terminalSettings = $terminalPaths |
    Where-Object { Test-Path $_ } |
    Select-Object -First 1

if ($terminalSettings) {
    Restore-Config `
        "$root\windows-terminal\settings.json" `
        $terminalSettings
} else {
    Write-Warning "Start Windows Terminal first, then run restore again."
}

Write-Host "Configuration restored. Restart Terminal." -ForegroundColor Green
