---
name: commit-message
description: Name Git branches, commits and pull requests in the house format (feature/fix/docs/chore branches; feat/fix/docs/chore commit and PR titles with a ticket). Use whenever creating a branch, creating or amending a commit, opening or renaming a pull request, or when asked for any of these names.
---

# Branches, commits and pull requests

One convention for all three, so the history reads the same everywhere.

## Types

| Change | Branch prefix | Commit / PR type |
|---|---|---|
| New behavior or capability | `feature/` | `feat` |
| Bug fix | `fix/` | `fix` |
| Documentation only | `docs/` | `docs` |
| Maintenance: dependencies, config, refactors, CI | `chore/` | `chore` |

No other types. When a change mixes several, use the most significant one
(`feat` > `fix` > `chore` > `docs`), or split it.

## Branches

```
<prefix><ticket>-<short-kebab-description>
```

- `feature/ABC-123-retry-upload` (work)
- `fix/12-homebrew-untrusted-taps` (personal, issue #12)
- `docs/new-machine-steps` (no ticket)

Lowercase, words joined by `-`, at most about five words. Never commit directly
to `main`.

## Commits

Format of the subject line:

```
<type>: <Imperative verb phrase> (<ticket>)
```

Example: `fix: Retry upload on timeout (ABC-123)`

1. **Type** is one of `feat`, `fix`, `docs`, `chore`, followed by a colon and a
   space.
2. **Capital letter** after the colon, then a verb in the **imperative mood**:
   "Add", "Fix", "Remove", never "Added" or "Adds".
3. **Keep it short**: the description (everything between `: ` and the ticket)
   is at most 50 characters. The ticket suffix does not count toward the limit.
4. No period at the end of the subject.
5. Put the **ticket at the end of the subject**, in parentheses.
6. If more explanation is needed, leave a blank line after the subject and add a
   body wrapped at 72 characters. Explain what changed and **why**, not how.
7. One logical change per commit.

## Pull requests

- **Title**: exactly the commit format above, `<type>: <Imperative phrase>
  (<ticket>)`. Pull requests are squash-merged and the title becomes the commit
  on `main`, so it must follow the commit rules.
- The type matches the branch prefix: a `feature/` branch opens a `feat:` pull
  request.
- **Body**: `## Why` (the problem), `## What` (the change), `## Checks` (what
  was run and its result, including what failed or was not run).
- One logical change per pull request.

## Finding the ticket

- **Work**: use the ticket key from the branch name (for example
  `feature/ABC-123-retry-upload` gives `ABC-123`).
- **Personal projects**: use the GitHub issue number from the branch name or
  from the task being worked on, written as `(#12)`. GitHub links it
  automatically.
- If no ticket can be determined from the branch or the conversation, **ask
  once** instead of inventing one. If the user confirms there is none, omit the
  suffix.

## Do not

- Do not put secrets, credentials or internal URLs in a branch name, message or
  pull request.
- Do not add attribution lines unless the environment explicitly requires them.
