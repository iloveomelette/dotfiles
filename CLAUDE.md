# CLAUDE.md

## Repository Overview

This is a macOS-focused dotfiles repository that manages system configuration, shell setup, and application settings through symlinks and installation scripts.

## Key Implementation Details

### Secrets and Machine-specific Settings
- Never write tokens or credentials in tracked files. `runcom/.zshrc` sources `~/.zshrc.local` (untracked, mode 600) at the end; put secrets and installer-appended lines there.
- `.githooks/pre-commit` runs `gitleaks` on staged changes. The `.gitignore` is a whitelist, so new tracked paths must be added with `!` rules.

### VSCode Settings
- VSCode settings must be manually created first (JSON files) before running `make link-vscode`
- Backup is created at `~/vscode-backup/` before linking
