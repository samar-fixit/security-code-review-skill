#!/usr/bin/env bash
# Install the security-code-review Claude Code skill.
# Usage: curl -fsSL https://raw.githubusercontent.com/samar-fixit/security-code-review-skill/main/skill.sh | sh
# Project-scoped install: curl -fsSL .../skill.sh | sh -s -- .claude/skills/security-code-review
set -eu

RAW_URL="https://raw.githubusercontent.com/samar-fixit/security-code-review-skill/main/SKILL.md"
DEST="${1:-$HOME/.claude/skills/security-code-review}"

mkdir -p "$DEST"
curl -fsSL "$RAW_URL" -o "$DEST/SKILL.md"
echo "Installed security-code-review skill to $DEST/SKILL.md"
