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
mkdir -p "$CLAUDE_DIR"
for ENTRY in CLAUDE.md settings.json skills rules ; do
  SOURCE="$DOTFILES_DIR/claude/$ENTRY"
  TARGET="$CLAUDE_DIR/$ENTRY"
  # Move a real file or directory aside instead of overwriting it.
  if [[ -e "$TARGET" && ! -L "$TARGET" ]]; then
    mkdir -p "$CLAUDE_BACKUP_DIR"
    mv -v "$TARGET" "$CLAUDE_BACKUP_DIR/"
  fi
  ln -snfv "$SOURCE" "$TARGET"
done

echo "[Step 3] Wrap up..."
unset DOTFILE ENTRY SOURCE TARGET

echo "[Step 4] Open a separate tab to activate zinit later..."
