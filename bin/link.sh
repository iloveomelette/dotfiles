#!/bin/zsh
set -ue

DOTFILES_DIR="$HOME/.dotfiles"

echo "[Step 1] Link dotfiles..."
for DOTFILE in "$DOTFILES_DIR"/{git,runcom}/.??* ; do
  ln -snfv "$DOTFILE" "$HOME"
done

echo "[Step 2] Link Claude Code settings..."
# Only these entries are managed. Everything else in ~/.claude
# (history, projects, plugins, credentials, etc.) is left untouched.
CLAUDE_DIR="$HOME/.claude"
CLAUDE_BACKUP_DIR="$CLAUDE_DIR/backups/dotfiles-$(date +%Y%m%d%H%M%S)"

# Link $1 to $2. A real file or directory at $2 is moved to the backup
# directory (keeping its path relative to ~/.claude) instead of being overwritten.
link_claude_entry() {
  local source="$1" target="$2"
  if [[ -e "$target" && ! -L "$target" ]]; then
    local backup="$CLAUDE_BACKUP_DIR/${target#$CLAUDE_DIR/}"
    mkdir -p "${backup:h}"
    mv -v "$target" "$backup"
  fi
  ln -snfv "$source" "$target"
}

mkdir -p "$CLAUDE_DIR"
for ENTRY in CLAUDE.md settings.json rules ; do
  link_claude_entry "$DOTFILES_DIR/claude/$ENTRY" "$CLAUDE_DIR/$ENTRY"
done

# ~/.claude/skills stays a real directory, because Claude Code also writes
# skills synced from the claude.ai account there (skills/synced, skills/.trash).
# Link each skill in this repository one by one.
if [[ -L "$CLAUDE_DIR/skills" ]]; then
  rm -v "$CLAUDE_DIR/skills"
fi
mkdir -p "$CLAUDE_DIR/skills"
for SKILL in "$DOTFILES_DIR"/claude/skills/*(/N) ; do
  link_claude_entry "$SKILL" "$CLAUDE_DIR/skills/${SKILL:t}"
done
# Remove links to skills that no longer exist in this repository.
for LINK in "$CLAUDE_DIR"/skills/*(@N) ; do
  if [[ "$(readlink "$LINK")" == "$DOTFILES_DIR/claude/skills/"* && ! -e "$LINK" ]]; then
    rm -v "$LINK"
  fi
done

echo "[Step 3] Wrap up..."
unset DOTFILE ENTRY SKILL LINK

echo "[Step 4] Open a separate tab to activate zinit later..."
