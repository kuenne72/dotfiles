#!/usr/bin/env bash
set -e

# Claude Code installieren falls nicht vorhanden
if ! command -v claude &> /dev/null; then
  npm install -g @anthropic-ai/claude-code
fi

# Skills repo klonen oder updaten
SKILLS_DIR="$HOME/.local/share/mattpocock-skills"
if [ -d "$SKILLS_DIR/.git" ]; then
  git -C "$SKILLS_DIR" pull --quiet
else
  mkdir -p "$(dirname "$SKILLS_DIR")"
  git clone --depth 1 https://github.com/mattpocock/skills.git "$SKILLS_DIR"
fi

# Skills nach ~/.claude/skills/ symlinken
bash "$SKILLS_DIR/scripts/link-skills.sh"
