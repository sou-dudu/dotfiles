#!/usr/bin/env bash
# Prepare a new Mac from this repository. Previews by default; --apply installs.
set -eu

ROOT="$(cd "$(dirname "$0")" && pwd)"
APPLY=0
IOS=0

for argument in "$@"; do
  case "$argument" in
    --apply) APPLY=1 ;;
    --ios) IOS=1 ;;
    -h | --help)
      echo "usage: bootstrap.sh [--apply] [--ios]"
      echo "Without --apply, only shows what would change."
      echo "--ios also covers the iOS development tools (Brewfile.ios)."
      exit 0
      ;;
    *)
      echo "ERROR: unknown argument: $argument" >&2
      exit 2
      ;;
  esac
done

if [ "$(uname -s)" != "Darwin" ]; then
  echo "ERROR: bootstrap.sh targets macOS only." >&2
  exit 1
fi

if ! xcode-select -p >/dev/null 2>&1; then
  echo "ERROR: the Command Line Tools are not installed (they provide git and python3)." >&2
  echo "Run 'xcode-select --install', then run this script again." >&2
  exit 1
fi

# Right after installing Homebrew, the current shell does not have it on PATH
# yet (the linked ~/.zprofile only takes effect in new shells), so look for it.
find_brew() {
  command -v brew >/dev/null 2>&1 && return 0
  for brew_bin in /opt/homebrew/bin/brew /usr/local/bin/brew; do
    if [ -x "$brew_bin" ]; then
      eval "$("$brew_bin" shellenv)"
      return 0
    fi
  done
  return 1
}

if ! find_brew; then
  if [ "$APPLY" -eq 1 ]; then
    # The official installer; it asks for the password itself. Do not add the
    # `brew shellenv` line it suggests: the linked ~/.zprofile already does.
    echo "== Installing Homebrew (official installer from brew.sh)"
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    find_brew || {
      echo "ERROR: Homebrew was installed but cannot be found." >&2
      exit 1
    }
  else
    echo "TODO  install Homebrew (--apply runs the official installer from brew.sh)"
    echo "Dry run stops here: the rest needs Homebrew."
    exit 0
  fi
fi

# A failing step must not stop the others: a single package that cannot be
# downloaded should not leave a new machine without its configuration links.
failed=0

brewfiles=("$ROOT/Brewfile")
if [ "$IOS" -eq 1 ]; then
  brewfiles+=("$ROOT/Brewfile.ios")
fi

# Homebrew refuses formulae from third-party taps until they are trusted.
# Trust exactly the tap formulae the Brewfiles name, nothing else in those taps.
echo "== Homebrew tap formulae"
for formula in $(sed -nE 's/^brew "([^/"]+\/[^/"]+\/[^"]+)".*/\1/p' "${brewfiles[@]}"); do
  if [ "$APPLY" -eq 1 ]; then
    if brew trust --help >/dev/null 2>&1; then
      brew trust --formula "$formula" || failed=1
    fi
  else
    echo "TRUST $formula"
  fi
done

for brewfile in "${brewfiles[@]}"; do
  echo "== Homebrew packages ($(basename "$brewfile"))"
  if [ "$APPLY" -eq 1 ]; then
    brew bundle --file="$brewfile" || failed=1
  else
    # `check` exits non-zero when something is missing; that is not an error here.
    brew bundle check --file="$brewfile" --verbose || true
  fi
done

for installer in install_wezterm.py install_skills.py install_shell.py; do
  echo "== ${installer%.py}"
  if [ "$APPLY" -eq 1 ]; then
    python3 "$ROOT/scripts/$installer" --apply || failed=1
  else
    python3 "$ROOT/scripts/$installer"
  fi
done

echo "== Git identity"
for identity in personal work; do
  identity_file="$HOME/.config/git/identity-$identity"
  if [ -f "$identity_file" ]; then
    echo "OK    $identity_file"
  else
    echo "TODO  create $identity_file from git/identity-$identity.example"
  fi
done

echo "== WezTerm icon"
wezterm_app="/Applications/WezTerm.app"
if [ ! -d "$wezterm_app" ]; then
  echo "SKIP  WezTerm is not installed"
elif ! command -v fileicon >/dev/null 2>&1; then
  echo "SKIP  fileicon is not installed (it comes with the Brewfile)"
elif [ "$APPLY" -eq 1 ]; then
  # A WezTerm upgrade restores the original icon; run this again to re-apply.
  fileicon set "$wezterm_app" "$ROOT/wezterm/icon.icns" || failed=1
else
  echo "ICON  $wezterm_app <- $ROOT/wezterm/icon.icns"
fi

# Claude Code must come from one place only. The Brewfile installs it; the
# native installer (curl claude.ai/install.sh) puts a second copy in
# ~/.local/bin, which comes first on PATH and silently shadows the Homebrew one.
echo "== Claude Code"
native_claude="$HOME/.local/bin/claude"
if [ -e "$native_claude" ] || [ -L "$native_claude" ]; then
  echo "WARN  a second Claude Code from the native installer is at $native_claude"
  echo "      and shadows the Homebrew one. Remove it (settings in ~/.claude stay):"
  echo "      rm $native_claude && rm -rf ~/.local/share/claude"
elif command -v claude >/dev/null 2>&1; then
  echo "OK    $(command -v claude)"
else
  echo "TODO  claude is not installed yet (it comes with the Brewfile)"
fi

if [ "$failed" -eq 1 ]; then
  echo
  echo "ERROR: some steps failed; see the output above. The rest was applied." >&2
  exit 1
fi

if [ "$APPLY" -eq 1 ]; then
  echo
  echo "Done. Load the new shell now with:  exec zsh -l"
  echo "Then do the logins in docs/new-machine.md (step 2)."
fi
