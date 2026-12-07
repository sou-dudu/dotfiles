# New Mac

From a factory-fresh Mac to a working setup. Everything except the logins in
step 2 is done by `bootstrap.sh`.

## 1. Install: three commands

```bash
xcode-select --install     # git and python3; wait for the dialog to finish
git clone https://github.com/sou-dudu/dotfiles.git ~/Projects/dotfiles
~/Projects/dotfiles/bootstrap.sh --apply
```

Then load the new shell: `exec zsh -l` (or open a new terminal).

`--apply` does everything else, in order: installs Homebrew with the official
installer if it is missing, trusts the two third-party tap formulae the
`Brewfile` names (OpenCode, Terraform), installs the `Brewfile`, and links the
WezTerm, skills, zsh, Starship and Git configuration. It asks for your password
once or twice (Homebrew and apps); that is expected.

Run `~/Projects/dotfiles/bootstrap.sh` without `--apply` first to see what it
would do; it changes nothing.

### Do not

These are the steps that broke the last install:

- **Do not install Claude Code with `curl … claude.ai/install.sh`.** It comes
  with the `Brewfile`. A second copy lands in `~/.local/bin`, which wins on
  `PATH`, and you end up running a different version than Homebrew updates.
  `bootstrap.sh` warns if it finds one, with the command to remove it.
- **Do not add the `brew shellenv` line** the Homebrew installer suggests. The
  linked `~/.zprofile` already does it (an old `~/.zprofile` is backed up).
- **Do not clone again** if `~/Projects/dotfiles` exists: `git clone` refuses.
  Update instead: `git -C ~/Projects/dotfiles pull --ff-only`.
- **Do not install apps by hand first** (Claude, Chrome, …). If you did,
  `brew bundle` adopts them and asks for your password; that is fine.

Re-running `bootstrap.sh --apply` is always safe: existing files are backed up
as `*.backup-<timestamp>`, never deleted, and installed packages are skipped
(outdated ones are upgraded). Machine-specific settings go in `~/.zshrc.local`
and `~/.zprofile.local`, which are never tracked.

## 2. Manual steps

These are deliberately not scripted: they involve credentials, and this
repository never stores credential values.

- [ ] Sign in to 1Password and enable its CLI integration.
- [ ] `gh auth login`: Git uses this token for GitHub over HTTPS, so there is no
      separate credential to set up (see [git.md](git.md)).
- [ ] Open Tailscale, allow its VPN configuration and sign in with the same
      account as the other devices; see [tailscale.md](tailscale.md).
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
