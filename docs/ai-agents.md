# AI agents

The goal is that switching tool or provider costs nothing. Behavior is written
once, in a neutral format, and each tool only gets a thin link to it.

## Skills

Skills live once, in [`skills/`](../skills), as standard `SKILL.md` folders.
`scripts/install_skills.py` links each one into both tools:

```
skills/<name>  ->  ~/.claude/skills/<name>           (Claude Code)
               ->  ~/.config/opencode/skills/<name>  (OpenCode)
```

```bash
python3 scripts/install_skills.py          # preview
python3 scripts/install_skills.py --apply
```

Each skill is linked on its own, so skills installed by plugins in the same
folders are not touched. OpenCode denies skills by default; a new skill also
needs an `allow` entry in `opencode/opencode.jsonc`.

To use the same skills at work, clone this public repository inside WSL (or copy
`skills/`) and run the installer. Skills here must never contain company
information.

## T3 Code

[T3 Code](https://t3.codes/) (`cask "t3-code"`, open source, MIT) is one
desktop window for driving several agent CLIs: Claude Code, OpenCode, Codex and
others. Each thread can run in its own Git worktree, so agents can work in
parallel without stepping on each other.

It only drives the CLIs already installed and signed in on the machine
(`claude`, `opencode`, …). It holds no keys of its own, and prompts go straight
from this Mac to each provider.

Policy caveats:

- T3 Code starts `opencode` directly, **not through `bin/opencode-safe`**. The
  untrusted-project restrictions in that launcher do not apply inside T3 Code,
  so open only trusted projects there.
- Keep threads in **Supervised** mode by default. *Full access* skips every
  approval.
- Remote access (`t3 up`, T3 Connect) stays off until it has been reviewed, like
  an MCP server.

## Branches, commits and pull requests

The `commit-message` skill holds the naming convention, so every agent names
things the same way. Summary in [git.md](git.md#naming).

## MCP servers

None enabled. Each one needs its command, package source, credentials, tool
surface and read/write authority reviewed first. See [ios.md](ios.md) for the
first candidate.

## Not centralized yet

Permissions, hooks and Claude Code `settings.json` are deliberately left for
later: they differ per tool and are not portable.
