#!/usr/bin/env bash
#
# Codespaces dotfiles bootstrap
# Wird von GitHub Codespaces automatisch in jedem neuen Codespace ausgeführt.
#
set -euo pipefail

echo "→ Bootstrapping dev environment..."

# 1. Claude Code CLI installieren (falls nicht vorhanden)
if ! command -v claude &> /dev/null; then
  echo "→ Installing Claude Code CLI..."
  npm install -g @anthropic-ai/claude-code
else
  echo "✓ Claude Code already installed"
fi

# 2. mattpocock/skills repo klonen oder updaten
SKILLS_REPO="$HOME/.local/share/mattpocock-skills"
if [ -d "$SKILLS_REPO/.git" ]; then
  echo "→ Updating mattpocock skills..."
  git -C "$SKILLS_REPO" pull --quiet || true
else
  echo "→ Cloning mattpocock skills..."
  mkdir -p "$(dirname "$SKILLS_REPO")"
  git clone --depth 1 https://github.com/mattpocock/skills.git "$SKILLS_REPO"
fi

# 3. Skills nach ~/.claude/skills/ symlinken
echo "→ Linking skills to ~/.claude/skills/..."
mkdir -p "$HOME/.claude/skills"
bash "$SKILLS_REPO/scripts/link-skills.sh"

echo "✓ Dotfiles bootstrap complete."
echo "  Run 'claude' to start Claude Code."
echo "  Skills are available in ~/.claude/skills/"
