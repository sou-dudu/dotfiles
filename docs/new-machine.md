# New Mac

From a factory-fresh Mac to a working setup. Everything except the manual steps
below is done by `bootstrap.sh`.

## 1. Prerequisites

A new Mac has neither `git` nor `python3`, and the repository needs both: `git`
to clone it and `python3` for the installers in `scripts/`. Both come with the
Command Line Tools:

```bash
xcode-select --install
```

Then install Homebrew from <https://brew.sh>. `bootstrap.sh` checks for both but
installs neither, so you can read the official Homebrew installer before running
it.

The Homebrew installer ends by asking you to add `brew shellenv` to
`~/.zprofile`. You can skip that: `bootstrap.sh` finds Homebrew on its own, and
`--apply` links `zsh/zprofile` to `~/.zprofile`, which does the same in every
new shell. If you already added the line, the old `~/.zprofile` is backed up.

## 2. Clone and preview

```bash
mkdir -p ~/Projects && cd ~/Projects
git clone https://github.com/sou-dudu/dotfiles.git
cd dotfiles
./bootstrap.sh
```

Without arguments the script changes nothing. It lists the Homebrew packages
that are missing or outdated and the links it would create. On a Mac that
already has some of them, `--apply` also upgrades the outdated ones. Existing files are backed up as
`*.backup-<timestamp>`, never deleted.

## 3. Apply

```bash
./bootstrap.sh --apply
```

This installs the `Brewfile` and links the WezTerm, skills, zsh (`~/.zshrc` and
`~/.zprofile`), Starship and Git configuration. An existing `~/.zshrc` or
`~/.zprofile` is moved aside as `*.backup-<date>`. Machine-specific settings go
in `~/.zshrc.local` and `~/.zprofile.local`, which are never tracked. Your Git
identity is not in the repository: see [git.md](git.md).

Open a new terminal afterwards so Homebrew, Starship and pyenv are loaded.

### Apps already installed by hand

`brew bundle` refuses to overwrite an app that was installed outside Homebrew.
On a Mac that already has them, let Homebrew take ownership once:

```bash
brew install --cask --adopt claude google-chrome obsidian telegram vlc
```

## 4. Manual steps

These are deliberately not scripted: they involve credentials, and this
repository never stores credential values.

- [ ] Sign in to 1Password and enable its CLI integration.
- [ ] `gh auth login`: Git uses this token for GitHub over HTTPS, so there is no
      separate credential to set up (see [git.md](git.md)).
- [ ] Sign in to Tailscale (needed to reach this Mac from the iPhone).
- [ ] Sign in to OpenCode providers; the authentication store stays outside Git.
- [ ] Create `~/.config/git/identity-personal` (and `identity-work` on a work
      machine) from the examples in `git/`; see [git.md](git.md).
- [ ] Add the machine's SSH key to GitHub. Generate a new key per machine.
- [ ] For `--ios`, sign in to the App Store first: `mas` installs Xcode with
      your Apple ID.
- [ ] Set the keyboard layout and remap Caps Lock to Escape/Ctrl in System
      Settings.

## Not covered yet

- OpenCode policy links (`scripts/install.py`) need the sibling `agent-kit`
  checkout and are installed separately, following
  [staging-agent-kit.md](staging-agent-kit.md).
- tmux and editor configuration are not in the repository yet.

## Work PC (Windows)

Only WezTerm is configured there. Install it with `winget install wez.wezterm`
and copy `wezterm/wezterm.lua` to `%USERPROFILE%\.config\wezterm\wezterm.lua`.
