#!/usr/bin/env bash
# Install teacher skill globally: ~/.claude/skills (Cursor + Claude Code) + ~/.kimi/skills
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# Find link-user-skill.sh in ancestor directories
SM="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
while [[ "$SM" != "/" && ! -f "$SM/scripts/link-user-skill.sh" ]]; do
  SM="$(dirname "$SM")"
done
if [[ ! -f "$SM/scripts/link-user-skill.sh" ]]; then
  echo "error: cannot find link-user-skill.sh in ancestor directories" >&2
  exit 1
fi

# Remove legacy teacher-cs install paths (pre-unified skill)
for legacy in \
  "${HOME}/.agents/skills/teacher-cs-cursor" \
  "${HOME}/.agents/skills/teacher-cs-claude" \
  "${HOME}/.agents/skills/teacher-cs-codex" \
  "${HOME}/.cursor/skills/teacher-cs" \
  "${HOME}/.claude/skills/teacher-cs" \
  "${HOME}/.codex/skills/teacher-cs" \
  "${HOME}/.claude/commands/teacher-cs.md"; do
  [[ -L "$legacy" || -e "$legacy" ]] && rm -rf "$legacy" 2>/dev/null || true
done

bash "${SM}/scripts/link-user-skill.sh" "${ROOT}" "teacher"
echo "Restart Cursor / Claude Code / Kimi Code after install."
