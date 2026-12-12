---
name: create-pr
description: Pushes the current branch and opens a GitHub pull request with a well-structured description that follows the repository's PR template.
argument-hint: "[draft] [base-branch]"
disable-model-invocation: true
allowed-tools: Bash(git status:*), Bash(git diff:*), Bash(git log:*), Bash(git branch:*), Bash(git ls-remote:*), Bash(git push:*), Bash(gh pr create:*), Bash(gh pr list:*), Bash(gh pr view:*), Bash(gh repo view:*)
---

# Create PR

## Current state

- Branch: !`git branch --show-current 2>&1 || true`
- Status: !`git status --short 2>&1 || true`

## Arguments

Read the words in `$ARGUMENTS`.

- `draft`: create the PR as a draft.
- Any other word: use it as the base branch.
- No base branch given: use `develop` if it exists on origin (`git ls-remote --heads origin develop`). Otherwise use the repository's default branch (`gh repo view --json defaultBranchRef -q .defaultBranchRef.name`).

## Steps

1. If there are uncommitted changes, stop and ask the user whether to commit them first.
2. If an open PR already exists for this branch (`gh pr list --head <branch>`), push new commits and report its URL instead of creating another one.
3. Read the changes with `git log` and `git diff` against the base branch.
4. If the repository has a PR template (`.github/PULL_REQUEST_TEMPLATE.md`, `.github/pull_request_template.md`, or `.github/PULL_REQUEST_TEMPLATE/`), follow its structure.
5. Write a title that summarizes the change, and a body that covers what changed, why, and anything a reviewer should know.
6. Push the branch with `git push -u origin <branch>`.
7. Create the PR.
   - Regular: `gh pr create -B <base> -t "<title>" -b "<body>"`
   - Draft: `gh pr create -B <base> -d -t "<title>" -b "<body>"`
8. Open it in the browser with `gh pr view --web`, and report the URL.
