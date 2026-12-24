#!/usr/bin/env bash
set -euo pipefail

PATHS=(
  "${HOME}/.gemini/config/skills/document-it"
  "${HOME}/.codex/skills/document-it"
  "${HOME}/.claude/skills/document-it"
  "${HOME}/.empryo/skills/document-it"
  "${HOME}/.agents/skills/document-it"
)

for p in "${PATHS[@]}"; do
  if [[ -L "${p}" || -e "${p}" ]]; then
    rm -rf "${p}"
    echo "Removed: ${p}"
  fi
done

echo "Document-It skill uninstalled."
