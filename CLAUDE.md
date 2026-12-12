# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Overview

This is a macOS-focused dotfiles repository that manages system configuration, shell setup, and application settings through symlinks and installation scripts.

## Architecture

### Directory Structure

- `bin/`: Installation and setup scripts
- `claude/`: Claude Code user settings (`CLAUDE.md`, `settings.json`, `skills/`, `rules/`)
- `git/`: Git configuration files (`.gitconfig`, `.gitignore_global`, etc.)
- `runcom/`: Shell runtime configuration (`.zshrc`, `.zprofile`)
- `system/`: Shell customizations (`.aliases`, `.functions`)
- `vscode/`: VSCode settings, keybindings, and snippets

### Symlink System

The repository uses symlinks to connect dotfiles to their target locations:
- `make link`: Symlinks files from `git/` and `runcom/` directories to `$HOME`, `claude/{CLAUDE.md,settings.json,rules}` to `~/.claude/`, and each `claude/skills/<name>` to `~/.claude/skills/<name>`
  - `~/.claude/skills` itself stays a real directory, because Claude Code writes skills synced from the claude.ai account there (`skills/synced`, `skills/.trash`). Never link the whole directory into this public repository.
  - Existing real files in `~/.claude` are moved to `~/.claude/backups/dotfiles-<timestamp>/` first
- `make link-vscode`: Symlinks VSCode settings from `vscode/` to `~/Library/Application Support/Code/User/`

## Common Commands

### Setup and Installation
```sh
# Full setup (init + link + brew + macos)
make all

# Individual steps
make init          # Initialize preferences (installs Homebrew if needed)
make link          # Symlink dotfiles (git, runcom)
make brew          # Install packages via Brewfile
make macos         # Apply macOS defaults
make link-vscode   # Symlink VSCode settings
make hooks         # Enable the gitleaks pre-commit hook (core.hooksPath = .githooks)
```

### Development Tasks
```sh
# Install packages via Homebrew bundle
brew bundle --file=bin/Brewfile

# Test individual scripts
./bin/init.sh
./bin/link.sh
./bin/brew.sh
./bin/defaults.sh
./bin/link-vscode.sh
```

## Key Implementation Details

### Secrets and Machine-specific Settings
- Never write tokens or credentials in tracked files. `runcom/.zshrc` sources `~/.zshrc.local` (untracked, mode 600) at the end; put secrets and installer-appended lines there.
- `.githooks/pre-commit` runs `gitleaks` on staged changes. The `.gitignore` is a whitelist, so new tracked paths must be added with `!` rules.

### Claude Code Settings
- `claude/skills/<name>/SKILL.md`: user-level skills (the old `commands/` format is not used). After adding a skill, run `make link` to link it.
- `claude/rules/*.md`: user-level rules; use `paths` frontmatter to load a rule only for matching files (e.g. `claude/rules/ruby.md`)
- Claude Code writes to `~/.claude/settings.json` (e.g. `/model`, plugin toggles). Because it is a symlink, those changes appear as diffs in `claude/settings.json`; review and commit them.
- Do not put secrets in `claude/settings.json`. Machine-specific overrides belong in `~/.claude/settings.local.json` (not managed here).

### Zsh Configuration
- Uses zinit for plugin management (auto-installs on first run)
- Loads system dotfiles from `system/.aliases` and `system/.functions` in `.zshrc`
- Integrates with mise for version management and kubectl for Kubernetes autocompletion

### VSCode Settings
- VSCode settings must be manually created first (JSON files) before running `make link-vscode`
- Backup is created at `~/vscode-backup/` before linking

### Package Management
- All Homebrew packages and casks are defined in `bin/Brewfile`
- Uses mise for programming language version management
