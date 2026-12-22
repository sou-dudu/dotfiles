---
name: commit-message
description: Name Git branches, commits and pull requests in the house format (feature/hotfix/docs/chore branches; feat/fix/docs/chore commits; Feature/Hotfix/Docs/Chore pull request titles). Use whenever creating a branch, creating or amending a commit, opening or renaming a pull request, or when asked for any of these names.
---

# Branches, commits and pull requests

One convention for every repository. Clear, short, simple words, in English.

| Change | Branch | Commit | Pull request title |
|---|---|---|---|
| New behavior | `feature/exam-mode` | `feat: Add exam mode` | `Feature/Add exam mode` |
| Bug fix | `hotfix/lost-progress` | `fix: Keep progress on sync` | `Hotfix/Keep progress on sync` |
| Documentation only | `docs/restore-guide` | `docs: Explain how to restore` | `Docs/Explain how to restore` |
| Maintenance | `chore/update-node` | `chore: Update Node to 24` | `Chore/Update Node to 24` |

No other types. If a change mixes several, split it or use the most significant
one (`feat` > `fix` > `chore` > `docs`).

## Branches

Lowercase, words joined by `-`, at most about five words. Never commit directly
to `main`.

## Commits

1. `<type>: <Description>`, with a colon and a space.
2. The description starts with an **imperative verb**: "Add", "Fix", "Remove",
   never "Added" or "Adds".
3. Its **first letter is a capital**; the rest is lowercase except proper names.
4. The whole subject is **at most 50 characters**, type included.
5. No period at the end.
6. A body only when context is needed: a blank line, then one or two lines on
   **why**, wrapped at 72 characters.
7. One logical change per commit.

## Pull requests

- **Title**: `<Type>/<Description>`, capitalized, with the same type as the
  branch.
- **Body**: `## Why` (the problem), `## What` (the change), `## Checks` (what
  was run and its result, including what failed or was not run). Short.
- One topic per pull request.
- Merge with a **merge commit**, so the commits stay on `main`.

## Tickets

Personal repositories do not use ticket codes. At work, add the code to the
branch and the title: `feature/ABC-123-retry-upload` and
`Feature/ABC-123-Retry upload on timeout`.

## Do not

- Do not put secrets, credentials or internal URLs in a branch name, message or
  pull request.
- Do not add attribution lines unless the environment explicitly requires them.
