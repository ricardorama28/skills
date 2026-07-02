#!/usr/bin/env bash
set -euo pipefail
REPO_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
echo "Actualizando kit desde $REPO_DIR ..."
git -C "$REPO_DIR" pull --ff-only
mkdir -p "$HOME/.claude"

# Si el destino ya existe como directorio real o archivo (no symlink), lo borramos
# para que el symlink se cree en su lugar y no adentro. Si ya es symlink, ln -sfn lo reemplaza.
link_kit() {
  local target="$1" dest="$2"
  if [ ! -L "$dest" ] && [ -e "$dest" ]; then
    rm -rf "$dest"
  fi
  ln -sfn "$target" "$dest"
}

link_kit "$REPO_DIR/agents"  "$HOME/.claude/agents"
link_kit "$REPO_DIR/skills"  "$HOME/.claude/skills"
echo "Kit enlazado:"
echo "  ~/.claude/agents -> $REPO_DIR/agents"
echo "  ~/.claude/skills -> $REPO_DIR/skills"
echo "Reiniciá la app de escritorio para que tome los cambios."
