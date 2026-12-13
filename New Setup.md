## Setting Up a New Computer

One of the main goals of this repository is to make the development environment portable, reproducible, and easy to restore.

Instead of manually installing and configuring every tool after reinstalling Windows or switching to a new computer, the installation and restoration scripts automate most of the process.

### What Is Restored?

| Component | Restoration |
|---|---|
| Windows Terminal | Automated installation |
| PowerShell 7 | Automated installation |
| PowerShell profile | Automated restoration |
| Oh My Posh | Automated installation |
| Custom terminal theme | Automated restoration |
| Windows Terminal settings | Automated restoration |
| Directory shortcuts | Automated restoration |
| Git autocomplete | Automated installation |
| Interactive repository selector | Automated restoration |
| Command history search configuration | Automated restoration |
| Developer CLI tools | Automated installation |
| AI assistant launchers | Automated restoration |
| Nerd Font | Manual installation |
| Copilot CLI and Codex CLI | Separate installation and authentication |
| Git credentials | Manual authentication |
| Working directories and repositories | Manual setup |

### Step 1: Install the Prerequisites

Open the default Windows PowerShell or Windows Terminal and execute:

```powershell
winget install --id Microsoft.WindowsTerminal -e
winget install --id Microsoft.PowerShell -e
winget install --id Git.Git -e
```

Close the terminal and open a new PowerShell 7 session.

Verify that the prerequisites are available:

```powershell
$PSVersionTable.PSVersion
git --version
winget --version
```

PowerShell should report version 7.x.

### Step 2: Clone the Dotfiles Repository

```powershell
git clone https://github.com/hristo-germanov/dotfiles.git "$HOME\dotfiles"

Set-Location "$HOME\dotfiles"
```

If the repository is private, authenticate using an authorized GitHub account.

The repository should be cloned into `$HOME\dotfiles`, as the configuration management shortcuts use this location.

### Step 3: Install All Development Tools

Review the installation script before executing it:

```powershell
Get-Content .\scripts\install.ps1
```

Run the installation:

```powershell
.\scripts\install.ps1
```

The script installs the configured tools and PowerShell modules, including:

| Tool | Purpose |
|---|---|
| Windows Terminal | Terminal application |
| PowerShell 7 | Command-line environment |
| Git | Version control |
| Oh My Posh | Terminal prompt customization |
| zoxide | Intelligent directory navigation |
| fzf | Interactive fuzzy search |
| ripgrep | Fast content search |
| fd | File and directory search |
| bat | Syntax-highlighted file visualization |
| jq | JSON processing |
| delta | Enhanced Git diff visualization |
| PSReadLine | Command predictions and autocomplete |
| PSFzf | Interactive PowerShell search |
| posh-git | Git autocomplete |

After installation, restart Windows Terminal to ensure that the newly installed executables are available through PATH.

### Step 4: Prepare the Workspace Directories

The default configuration uses the following workspace structure:

```text
C:\Work
├── GIT
└── Documentation
    └── Obsidian
```

To create the same structure on a new computer:

```powershell
$directories = @(
    "C:\Work"
    "C:\Work\GIT"
    "C:\Work\Documentation"
    "C:\Work\Documentation\Obsidian"
)

foreach ($directory in $directories) {
    New-Item -ItemType Directory -Path $directory -Force |
        Out-Null
}
```

Alternatively, use your preferred directory structure and update the PowerShell profile and Windows Terminal settings accordingly.

Git repositories and Obsidian vault content are not included in the terminal configuration backup. They must be cloned or restored separately.

### Step 5: Restore the Configuration

Open Windows Terminal at least once so that its settings file is generated.

Navigate to the dotfiles repository:

```powershell
Set-Location "$HOME\dotfiles"
```

Review the configuration files, paying particular attention to machine-specific paths.

Execute the restoration script:

```powershell
.\scripts\restore.ps1
```

The script restores:

- The PowerShell profile.
- The customized Oh My Posh theme.
- Windows Terminal settings.
- Custom shortcuts and functions.
- Repository navigation and selection.
- AI development tool launchers.
- Configuration management commands.

Existing configuration files are backed up before being overwritten, allowing the previous configuration to be recovered if necessary.

### Step 6: Install the Terminal Font

Install the Meslo Nerd Font:

```powershell
oh-my-posh font install meslo
```

Open Windows Terminal settings:

**Settings → Profiles → PowerShell → Appearance → Font face**

Select the installed Meslo Nerd Font.

This ensures that Oh My Posh symbols and terminal icons are displayed correctly.

### Step 7: Verify Windows Terminal Settings

Although the restoration script restores `settings.json`, some settings may require manual verification because they are machine-specific or managed by Windows itself.

| Setting | Recommended value |
|---|---|
| Default terminal application | Windows Terminal |
| Default profile | PowerShell 7 |
| Starting directory | `C:\Work` |
| Font face | Meslo Nerd Font |
| Color scheme | Personal preference |
| Automatically run as Administrator | Disabled for everyday development |

For administrative operations, create a separate elevated PowerShell profile.

Avoid adding a global `Set-Location` command to the PowerShell profile, as this would interfere with opening the terminal directly from File Explorer.

### Step 8: Configure Git

If Git has not been configured on the new computer, set your identity:

```powershell
git config --global user.name "Your Name"
git config --global user.email "your-email@example.com"
```

Authenticate with GitHub or your organization's Git provider using an approved authentication mechanism.

Git credentials and SSH private keys are intentionally excluded from this repository for security reasons.

### Step 9: Install AI Development Tools (Optional)

The PowerShell profile contains launchers for GitHub Copilot CLI and OpenAI Codex CLI. However, the tools themselves must be installed and authenticated separately.

#### GitHub Copilot CLI

```powershell
winget install --id GitHub.Copilot -e
```

Restart the terminal and launch:

```powershell
copilot
```

Follow the authentication instructions. If necessary, enter `/login` in the Copilot CLI session.

#### OpenAI Codex CLI

Install an approved Node.js LTS distribution if Node.js and npm are not already available:

```powershell
winget install --id OpenJS.NodeJS.LTS -e
```

Restart the terminal and install Codex:

```powershell
npm install -g @openai/codex
```

Launch Codex:

```powershell
codex
```

Follow the authentication instructions.

Once both tools are installed, the custom repository launchers can be used:

```powershell
ai
cx
```

Only use AI development tools that are authorized by your organization. Authentication, permissions, and subscriptions are managed independently of the dotfiles repository.

### Step 10: Restore Your Development Repositories

Clone your development repositories into the configured repository directory.

```powershell
repos

git clone <repository-url>
```

Once the repositories are available, the interactive repository selector will discover directories directly under the configured repository root.

```powershell
repo
```

There is no need to create an individual shortcut for every repository.

### Step 11: Verify the Installation

Restart Windows Terminal and execute the following commands.

#### Verify installed tools

```powershell
$PSVersionTable.PSVersion

git --version
oh-my-posh --version
zoxide --version
fzf --version
rg --version
fd --version
bat --version
jq --version
delta --version
```

#### Verify PowerShell modules

```powershell
Get-Module -ListAvailable PSReadLine, PSFzf, posh-git |
    Select-Object Name, Version
```

#### Verify directory navigation

```powershell
work
repos
obsidian
dotfiles
```

#### Verify interactive navigation

```powershell
repo
zi
```

Note that zoxide builds its directory history as you use the terminal. On a new computer, its database may initially be empty.

#### Verify Git autocomplete

Navigate to a Git repository, type the following command and press Tab:

```powershell
git switch 
```

Available Git branches should appear as suggestions.

#### Verify keyboard shortcuts

| Shortcut | Expected behavior |
|---|---|
| Ctrl + R | Interactive command history search |
| Ctrl + T | Interactive file search |
| Tab | Command autocomplete |
| F2 | Switch command prediction view |

#### Verify AI development tools

If installed and authenticated:

```powershell
ai
cx
```

Both commands should display the repository selector and launch the corresponding AI assistant after a repository is selected.

### Quick Setup Summary

For subsequent installations, the essential workflow can be summarized as follows.

Install the prerequisites:

```powershell
winget install --id Microsoft.WindowsTerminal -e
winget install --id Microsoft.PowerShell -e
winget install --id Git.Git -e
```

Open PowerShell 7:

```powershell
git clone https://github.com/hristo-germanov/dotfiles.git "$HOME\dotfiles"

Set-Location "$HOME\dotfiles"

.\scripts\install.ps1
```

Restart Windows Terminal, prepare the workspace directories, and review the configuration.

```powershell
Set-Location "$HOME\dotfiles"

.\scripts\restore.ps1

oh-my-posh font install meslo
```

Restart Windows Terminal again, verify the default profile and font, restore your repositories, and authenticate the development tools you need.

Your terminal environment should now be ready.

### Keeping the New Computer Synchronized

After making changes to the configuration:

```powershell
backup-terminal
dotfiles

git status
git diff
```

Review the changes before publishing them:

```powershell
git add .
git commit -m "Update development environment configuration"
git push
```

To retrieve configuration changes on another computer:

```powershell
dotfiles
git pull

.\scripts\restore.ps1
```

Back up any uncommitted local configuration changes before pulling and restoring.

### What Is Intentionally Not Restored?

For security and portability reasons, the following items are excluded:

- API keys and access tokens.
- Git credentials and SSH private keys.
- Copilot and Codex authentication data.
- AI assistant conversation history.
- PowerShell command history.
- zoxide navigation history.
- Development repository source code.
- Obsidian vault content.
- Machine-specific secrets and environment variables.
- IDE installations and project-specific SDKs.

These items must be configured independently using the appropriate authentication and installation mechanisms.

### Final Result

The objective is to maintain a reproducible Windows terminal environment that can be installed, restored, and maintained through Git.

The repository acts as the version-controlled source of the terminal configuration, making it easier to migrate between computers, recover from configuration problems, and continuously improve the development workflow.
