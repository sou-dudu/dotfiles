# dotfiles

My workstation as code: the same way of working on macOS and on Windows (WSL),
reproducible on a new machine with one command.

## Tools and why

| Tool | Why |
|---|---|
| **WezTerm** | One config file that works on macOS and Windows, with built-in panes and tabs. [Details](docs/terminal.md) |
| **Starship** | One prompt config for zsh and PowerShell: shortened path, Git branch and status, icons. [Details](docs/terminal.md) |
| **WSL** | Gives Windows the same Linux shell, Git and tools as the Mac. |
| **Homebrew** | One `Brewfile` lists every package, so a new Mac installs in one step. |
| **Git + GitHub CLI** | Version control and pull requests from the terminal, with separate personal and work identities. [Details](docs/git.md) |
| **OpenCode** | AI agent in the terminal, with a local permission policy and a safe launcher. [Details](docs/opencode.md) |
| **T3 Code** | One window to run and supervise Claude Code, OpenCode and other agents side by side. [Details](docs/ai-agents.md#t3-code) |
| **Shared skills** | One `skills/` folder linked into Claude Code and OpenCode, so changing tool costs nothing; includes the commit-message convention. [Details](docs/ai-agents.md) |
| **Xcode + SwiftLint** | iOS app development, kept in a separate `Brewfile.ios` so it never affects other setups. [Details](docs/ios.md) |
| **Terraform, kubectl, helm** | Daily infrastructure and CI/CD work. |
| **Tailscale** | One private network for the laptop, the Mac mini and the PC, with nothing exposed to the internet. [Details](docs/tailscale.md) |
| **VS Code (Vim keys) + Neovim** *(planned)* | One editing model: VS Code for daily work, Neovim for quick edits. |

## New machine

```bash
xcode-select --install
git clone https://github.com/sou-dudu/dotfiles.git ~/Projects/dotfiles
~/Projects/dotfiles/bootstrap.sh --apply   # without --apply: preview only
```

What not to do, and the manual login steps: [docs/new-machine.md](docs/new-machine.md).

## Rules

- Preview first; `--apply` to change anything. Existing files are backed up.
- No secrets in Git: those stay in a password manager.
- Reusable agent prompts live in a separate repository.
