#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CANONICAL="${HOME}/.agents/skills/document-it"

echo "Installing Document-It skill -> ${CANONICAL}"
rm -rf "${CANONICAL}"
mkdir -p "${CANONICAL}"

cp "${REPO_ROOT}/SKILL.md" "${CANONICAL}/SKILL.md"
cp -R "${REPO_ROOT}/assets" "${CANONICAL}/assets"
cp -R "${REPO_ROOT}/references" "${CANONICAL}/references"
echo "  ✓ Installed canonical skill -> ${CANONICAL}"

link_skill_dir() {
  local parent_dir="$1"
  local label="$2"
  if [[ -d "${parent_dir}" ]]; then
    mkdir -p "${parent_dir}/skills"
    rm -rf "${parent_dir}/skills/document-it"
    ln -s "${CANONICAL}" "${parent_dir}/skills/document-it"
    echo "  ✓ Linked ${label} -> ${parent_dir}/skills/document-it"
  fi
}

link_skill_dir "${HOME}/.gemini/config" "Antigravity"
link_skill_dir "${HOME}/.codex" "Codex"
link_skill_dir "${HOME}/.claude" "Claude Code"
link_skill_dir "${HOME}/.empryo" "Empryo"

echo ""
echo "Done! Trigger anytime with /document-it or 'use document-it to set up the 8 project docs'."
