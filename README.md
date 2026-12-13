# Windows Developer Environment – Dotfiles

A personalized, productivity-focused Windows development environment built around PowerShell 7, Windows Terminal, Git, and AI-assisted development tools.

The goal of this repository is to reduce repetitive tasks, simplify navigation, improve command-line productivity, and make the development environment reproducible across multiple machines.

## What Does It Look Like?

The environment uses a clean, minimalistic terminal prompt based on a customized Oh My Posh Pure theme.

```text
C:\Work ❯ work
C:\Work ❯ repos
C:\Work\GIT ❯ repo
C:\Work\GIT\MyProject main ❯ git status
```

The configuration removes unnecessary visual elements, including the username, excessive colors, and multiline prompts, while retaining useful contextual information such as the current directory and Git branch.

## Key Features

- Minimalistic and customizable terminal appearance.
- Fast navigation between frequently used directories.
- Custom shortcuts for development tools and workspaces.
- Intelligent directory navigation based on usage history.
- Interactive repository selection using fuzzy search.
- Command history search and autocomplete.
- Git command, branch, remote, and tag autocomplete.
- Quick launching of GitHub Copilot CLI and OpenAI Codex CLI.
- Enhanced file searching and content visualization.
- Version-controlled terminal configuration.
- Automated installation, backup, and restoration.
- Reproducible development environment across Windows machines.

## Technology Stack

| Tool | Purpose |
|---|---|
| Windows Terminal | Modern terminal with profiles, tabs, split panes, and keyboard shortcuts |
| PowerShell 7 | Extensible command-line shell and scripting environment |
| Oh My Posh | Customizable terminal prompt and Git context |
| PSReadLine | Command history, predictions, and autocomplete |
| zoxide | Intelligent directory navigation |
| fzf | Interactive fuzzy search |
| PSFzf | PowerShell integration with fzf |
| posh-git | Git autocomplete |
| ripgrep | Fast search within files |
| fd | Fast file and directory search |
| bat | File visualization with syntax highlighting |
| jq | JSON processing |
| delta | Enhanced Git diff visualization |
| GitHub Copilot CLI | AI-assisted development |
| OpenAI Codex CLI | AI-powered software engineering workflows |

## Repository Structure

```text
dotfiles/
├── powershell/
│   └── Microsoft.PowerShell_profile.ps1
├── oh-my-posh/
│   └── pure-custom.omp.json
├── windows-terminal/
│   └── settings.json
├── scripts/
│   ├── install.ps1
│   ├── backup.ps1
│   └── restore.ps1
├── .gitignore
└── README.md
```

## Prerequisites

- Windows 11
- Windows Package Manager (winget)
- Git
- PowerShell 7
- Access to any optional AI development tools you intend to use
- Permission to install software on your machine

## Getting Started

### 1. Install PowerShell and Git

```powershell
winget install Microsoft.PowerShell
winget install Git.Git
```

Open PowerShell 7 before continuing.

### 2. Clone the Repository

```powershell
git clone https://github.com/hristo-germanov/dotfiles.git "$HOME\dotfiles"

Set-Location "$HOME\dotfiles"
```

Repository access is required if the repository is private.

### 3. Install the Development Tools

Review the installation script before executing it.

```powershell
.\scripts\install.ps1
```

The installation script installs the configured command-line utilities and PowerShell modules.

### 4. Restore the Configuration

Review the configuration files and adjust machine-specific paths before restoring them.

```powershell
.\scripts\restore.ps1
```

The restoration script creates backup copies of existing configuration files before replacing them.

### 5. Install the Terminal Font

```powershell
oh-my-posh font install meslo
```

Configure Windows Terminal to use the installed Meslo Nerd Font:

**Settings → Profiles → PowerShell → Appearance → Font face**

### 6. Configure Windows Terminal

Set the following preferences:

| Setting | Recommended value |
|---|---|
| Default profile | PowerShell 7 |
| Default terminal application | Windows Terminal |
| Starting directory | Your preferred workspace |
| Font | Meslo Nerd Font |
| Automatically run as Administrator | Disabled by default |

Keeping administrative sessions separate is recommended, especially when working with AI coding agents and third-party scripts.

Restart Windows Terminal to apply the configuration.

## Directory Shortcuts

The PowerShell profile includes custom commands that eliminate repetitive directory navigation.

The following paths represent my personal workspace configuration. Adjust them to match your own environment.

| Command | Destination |
|---|---|
| `work` | `C:\Work` |
| `repos` | `C:\Work\GIT` |
| `obsidian` | `C:\Work\Documentation\Obsidian` |
| `home` | User home directory |
| `desktop` | Desktop |
| `downloads` | Downloads |
| `documents` | Documents |
| `codex-settings` | `$HOME\.codex` |
| `copilot-settings` | `$HOME\.copilot` |

Adding a new shortcut is straightforward:

```powershell
function projects {
    Set-Location "C:\Work\Projects"
}
```

## Intelligent Directory Navigation

zoxide remembers previously visited directories and allows navigation using partial directory names instead of full paths.

```powershell
z identity
z documentation
z projects
```

To interactively search previously visited directories:

```powershell
zi
```

This becomes increasingly useful as more directories are visited.

## Interactive Repository Selection

Instead of manually navigating through multiple Git repositories, use:

```powershell
repo
```

An interactive search allows you to filter repositories by name and select the desired directory.

```text
Repository> identity

  Identity.Services
> Identity.Web
  Identity.Tests
```

Press Enter to navigate to the selected repository.

The repository selector uses the configured repository root directory.

## AI-Assisted Development

The environment provides shortcuts for launching AI coding assistants directly within a selected repository.

### GitHub Copilot CLI

```powershell
ai
```

Select a repository to launch GitHub Copilot CLI in its working directory.

### OpenAI Codex CLI

```powershell
cx
```

Select a repository to launch Codex CLI in its working directory.

Both commands require the corresponding CLI to be installed and authenticated separately.

The original `copilot` and `codex` commands remain available for starting the tools directly in the current directory.

## Git Autocomplete

The posh-git module provides context-aware Git autocomplete.

Examples:

| Input | Press | Result |
|---|---|---|
| `git ch` | Tab | Matching Git commands |
| `git switch ` | Tab | Available branches |
| `git merge ` | Tab | Available branches |
| `git add ` | Tab | File suggestions |
| `git pull ` | Tab | Remote suggestions |
| `git log --` | Tab | Available parameters |

This reduces typing, helps discover available commands, and simplifies everyday Git operations.

## Keyboard Shortcuts

| Shortcut | Action |
|---|---|
| `Ctrl + R` | Interactive command history search |
| `Ctrl + T` | Interactive file and directory search |
| `Tab` | Command autocomplete |
| `F2` | Switch command prediction view |
| `Ctrl + Shift + T` | Open a new terminal tab |
| `Ctrl + Shift + W` | Close the current terminal tab |
| `Ctrl + ,` | Open Windows Terminal settings |

## Additional Developer Tools

### Search Within Files

```powershell
rg "GetCustomer"
```

### Find Files and Directories

```powershell
fd appsettings
```

### Display Source Code

```powershell
bat Program.cs
```

### Format JSON

```powershell
Get-Content appsettings.json -Raw | jq .
```

### Enhanced Git Diff

```powershell
git diff | delta
```

## Configuration Management

The environment can be customized directly from the terminal.

| Command | Description |
|---|---|
| `edit-profile` | Edit the PowerShell profile |
| `reload-profile` | Reload the PowerShell profile |
| `edit-theme` | Edit the Oh My Posh theme |
| `shortcuts` | Display configured shortcuts |
| `dotfiles` | Navigate to this repository |
| `backup-terminal` | Back up the current configuration |
| `restore-terminal` | Restore the saved configuration |
| `sync-terminal` | Back up, commit, and push configuration changes |

## Backup and Synchronization

The dotfiles repository acts as a version-controlled backup of the development environment.

A typical customization workflow is:

1. Update the PowerShell profile or terminal configuration.
2. Reload the profile and verify the changes.
3. Back up the updated configuration.
4. Review the Git changes.
5. Commit and push the changes.

```powershell
edit-profile

. $PROFILE

backup-terminal

dotfiles

git status
git diff
```

After reviewing the changes:

```powershell
git add .
git commit -m "Update terminal configuration"
git push
```

A convenience command is also available:

```powershell
sync-terminal "Add new repository shortcuts"
```

Use this command only after reviewing the configuration for sensitive information.

## Restoring on a New Machine

The primary benefit of maintaining a dotfiles repository is the ability to recreate the development environment on a new computer.

The general workflow is:

```powershell
git clone https://github.com/hristo-germanov/dotfiles.git "$HOME\dotfiles"

Set-Location "$HOME\dotfiles"

.\scripts\install.ps1
.\scripts\restore.ps1
```

Install the required font, review machine-specific paths, authenticate the required development tools, and restart Windows Terminal.

## Personalization

This repository is intended to serve as a starting point rather than a mandatory development standard.

Feel free to customize:

- Terminal themes and color schemes.
- Directory shortcuts.
- Repository locations.
- Keyboard shortcuts.
- Git aliases and configuration.
- AI development tools.
- PowerShell functions.
- Windows Terminal profiles.
- Additional command-line utilities.

You can fork the repository or create your own private dotfiles repository to maintain your personal configuration.

## Security Considerations

Never commit credentials, secrets, or sensitive company information to a dotfiles repository.

In particular, avoid committing:

- API keys and access tokens.
- SSH private keys.
- Git credentials.
- Environment variables containing secrets.
- PowerShell command history.
- AI assistant credentials and conversation history.
- Sensitive internal URLs or company-specific configuration.

Always review changes before committing and pushing them. Use an organization-approved repository when storing company-related configuration.

## Troubleshooting

| Problem | Suggested solution |
|---|---|
| Custom commands are not recognized | Verify the profile contents and run `. $PROFILE` |
| Old terminal theme returns after restart | Check the Oh My Posh initialization command in the PowerShell profile |
| Icons are displayed incorrectly | Install and configure a Nerd Font |
| Git autocomplete does not work | Verify that posh-git is installed and imported |
| Interactive search does not work | Verify that fzf and PSFzf are installed |
| Repository selector returns no results | Check the configured repository root path |
| A newly installed command is not recognized | Restart Windows Terminal and verify PATH |
| PowerShell profile cannot be loaded | Check execution policy and applicable organizational security settings |

## Design Principles

The environment follows five fundamental principles:

1. **Simplicity** — Keep the terminal clean and focused.
2. **Productivity** — Reduce repetitive commands and unnecessary navigation.
3. **Automation** — Automate frequently performed operations.
4. **Reproducibility** — Make the development environment easy to restore.
5. **Maintainability** — Treat personal configuration as version-controlled code.

## Future Improvements

Potential extensions include:

- Interactive Visual Studio solution selection.
- Git branch selection and switching.
- Machine-specific configuration overrides.
- Automated configuration validation.
- Additional AI-assisted development workflows.
- PowerShell startup performance optimization.
- Extended Visual Studio and VS Code configuration management.

---

**Spend less time navigating your development environment and more time building software.**
