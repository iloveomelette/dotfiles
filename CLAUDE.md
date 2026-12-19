# CLAUDE.md

## Repository Overview

This is a macOS-focused dotfiles repository that manages system configuration, shell setup, and application settings through symlinks and installation scripts.

## Key Implementation Details

### Secrets and Machine-specific Settings
- Never write tokens or credentials in tracked files. `runcom/.zshrc` sources `~/.zshrc.local` (untracked, mode 600) at the end; put secrets and installer-appended lines there.
- `.githooks/pre-commit` runs `gitleaks` on staged changes. The `.gitignore` is a whitelist, so new tracked paths must be added with `!` rules.

### Claude Code Settings
- `claude/skills/<name>/SKILL.md`: user-level skills (the old `commands/` format is not used). After adding a skill, run `make link` to link it.
- `claude/rules/*.md`: user-level rules; use `paths` frontmatter to load a rule only for matching files (e.g. `claude/rules/ruby.md`)
- `~/.claude/skills` itself stays a real directory, because Claude Code writes skills synced from the claude.ai account there (`skills/synced`, `skills/.trash`). Never link the whole directory into this public repository; `make link` links each `claude/skills/<name>` separately.
- `make link` moves existing real files in `~/.claude` to `~/.claude/backups/dotfiles-<timestamp>/` before linking.
- Claude Code writes to `~/.claude/settings.json` (e.g. `/model`, plugin toggles). Because it is a symlink, those changes appear as diffs in `claude/settings.json`; review and commit them.
- Do not put secrets in `claude/settings.json`. Machine-specific overrides belong in `~/.claude/settings.local.json` (not managed here).

### VSCode Settings
- VSCode settings must be manually created first (JSON files) before running `make link-vscode`
- Backup is created at `~/vscode-backup/` before linking
