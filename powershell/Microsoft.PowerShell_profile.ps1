
# ==========================================
# POWERSHELL PROFILE
# ==========================================

# --- Dotfiles management ---

function dotfiles {
    Set-Location "$HOME\dotfiles"
}

function backup-terminal {
    & "$HOME\dotfiles\scripts\backup.ps1"
}

function restore-terminal {
    & "$HOME\dotfiles\scripts\restore.ps1"
}

# --- Autocomplete & command history ---
Import-Module PSReadLine

Set-PSReadLineOption -PredictionSource History
Set-PSReadLineOption -PredictionViewStyle ListView

Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete

# --- Directory shortcuts ---
function home { Set-Location $HOME }
function desktop { Set-Location "$HOME\Desktop" }
function downloads { Set-Location "$HOME\Downloads" }
function documents { Set-Location "$HOME\Documents" }

# --- Custom directory shortcuts ---
function repos { Set-Location "C:\Work\GIT" }
function obsidian { Set-Location "C:\Work\Documentation\Obsidian" }
function work { Set-Location "C:\Work" }
function codex-settings { Set-Location "$HOME\.codex" }
function copilot-settings { Set-Location "$HOME\.copilot" }

# --- Profile management ---
function edit-profile { notepad $PROFILE }
function reload-profile { . $PROFILE }

# --- Interactive search ---
Import-Module PSFzf

Set-PsFzfOption `
    -PSReadlineChordProvider 'Ctrl+t' `
    -PSReadlineChordReverseHistory 'Ctrl+r'

$env:FZF_DEFAULT_OPTS = '--height=40% --layout=reverse --border'

# --- Repository selector ---
function repo {
    $selected = Get-ChildItem "C:\Work\GIT" -Directory |
        Select-Object -ExpandProperty Name |
        fzf --prompt="Repository> "

    if ($selected) {
        Set-Location (Join-Path "C:\Work\GIT" $selected)
    }
}

# --- Open current directory ---
function open { explorer.exe . }
function vs { devenv . }
function vscode { code . }

# --- Copilot repository launcher ---
function ai {
    $selected = Get-ChildItem "C:\Work\GIT" -Directory |
        Select-Object -ExpandProperty Name |
        fzf --prompt="Copilot repository> "

    if ($selected) {
        Set-Location (Join-Path "C:\Work\GIT" $selected)
        copilot
    }
}

# --- Codex repository launcher ---
function cx {
    $selected = Get-ChildItem "C:\Work\GIT" -Directory |
        Select-Object -ExpandProperty Name |
        fzf --prompt="Codex repository> "

    if ($selected) {
        Set-Location (Join-Path "C:\Work\GIT" $selected)
        codex
    }
}

# --- Profile management ---
function edit-theme {
    notepad "$HOME\pure-custom.omp.json"
}

# --- Git autocomplete ---
Import-Module posh-git

# --- Oh My Posh ---
oh-my-posh init pwsh --config "$HOME\pure-custom.omp.json" | Invoke-Expression

# --- Zoxide ---
Invoke-Expression (& { (zoxide init powershell | Out-String) })