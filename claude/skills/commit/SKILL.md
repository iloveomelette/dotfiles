---
name: commit
description: Creates well-formatted git commits, splitting unrelated changes into separate commits and following the repository's commit message convention (Conventional Commits by default). Use when the user asks to commit changes or wants a commit message.
argument-hint: "[--no-verify]"
allowed-tools: Bash(git status:*), Bash(git diff:*), Bash(git log:*), Bash(git add:*), Bash(git commit:*)
---

# Commit

## Current state

- Status: !`git status --short 2>&1 || true`
- Recent commits: !`git log --oneline -10 2>&1 || true`

## Steps

1. Run the project's checks unless `$ARGUMENTS` contains `--no-verify`. Find them in the project's CLAUDE.md, Makefile, `bin/`, or package scripts (e.g. `bin/rubocop`, `bundle exec rspec`, `npm test`). Skip this step if none are defined. If a check fails, ask the user whether to fix it first or commit anyway.
2. If files are already staged, commit only those. If nothing is staged, stage the modified and new files with `git add`.
3. Never stage files that may contain secrets, such as `.env*`, credentials, private keys, or `.claude/settings.local.json`. If such a file is changed, leave it unstaged and tell the user.
4. Read the staged diff with `git diff --staged`.
5. If the diff mixes unrelated concerns, split it into several commits and stage each one separately. Split by concern, by type of change (feature, fix, refactor, docs), or when the change is too large to review as one.
6. Write each commit message, then commit.

## Commit message

- Follow the convention used in the recent commits above (for example gitmoji prefixes such as `:sparkles:`).
- If the history shows no clear convention, use Conventional Commits: `<type>(<scope>): <description>`.
  - Types: `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `chore`.
  - Examples: `feat(user): add user resource`, `fix(auth): resolve token expiration bug`.
- Use the imperative mood ("add", not "added") and keep the first line under 72 characters.
- Make sure the message describes what the diff actually changes.
- Do not add a Claude co-author trailer.
