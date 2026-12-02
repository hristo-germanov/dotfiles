
$packages = @(
    "Microsoft.WindowsTerminal"
    "Microsoft.PowerShell"
    "Git.Git"
    "ajeetdsouza.zoxide"
    "JanDeDobbeleer.OhMyPosh"
    "junegunn.fzf"
    "BurntSushi.ripgrep.MSVC"
    "sharkdp.fd"
    "sharkdp.bat"
    "jqlang.jq"
    "dandavison.delta"
)

foreach ($package in $packages) {
    winget install --id $package -e --source winget
}

$modules = @(
    "PSReadLine"
    "PSFzf"
    "posh-git"
)

foreach ($module in $modules) {
    Install-Module $module -Scope CurrentUser -Force
}

Write-Host "Installation completed. Check for errors above."
