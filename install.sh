#!/usr/bin/env bash
set -euo pipefail
REPO_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
echo "Actualizando kit desde $REPO_DIR ..."
git -C "$REPO_DIR" pull --ff-only
mkdir -p "$HOME/.claude"
ln -sfn "$REPO_DIR/agents"  "$HOME/.claude/agents"
ln -sfn "$REPO_DIR/skills"  "$HOME/.claude/skills"
echo "Kit enlazado:"
echo "  ~/.claude/agents -> $REPO_DIR/agents"
echo "  ~/.claude/skills -> $REPO_DIR/skills"
echo "Reiniciá la app de escritorio para que tome los cambios."
