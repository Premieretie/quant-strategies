#!/usr/bin/env bash
# Install the requirements and link every skill into .claude/skills so Claude Code finds them.
# Usage: astra/setup.sh [--api]     (--api also installs the anthropic package for astra/agent.py)
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

API=0
for a in "$@"; do
  case "$a" in
    --api) API=1 ;;
    *) echo "unknown option: $a (only --api)" >&2; exit 1 ;;
  esac
done

PY="$(command -v python3 || command -v python || true)"
if [ -z "$PY" ]; then echo "python was not found on PATH." >&2; exit 1; fi

REQ=(-r strategies/requirements.txt -r bots/requirements.txt)
if [ "$API" = "1" ]; then REQ+=(-r astra/requirements.txt); fi
"$PY" -m pip install "${REQ[@]}"

# Claude Code reads one folder per skill: .claude/skills/<name>/SKILL.md
mkdir -p .claude/skills
made=0; ok=0
for d in skills/*/ strategies/*/ bots/*/; do
  d="${d%/}"
  [ -f "$d/SKILL.md" ] || continue
  name="$(basename "$d")"
  p=".claude/skills/$name"
  if [ -L "$p" ]; then ok=$((ok + 1)); continue; fi
  if [ -e "$p" ]; then echo "$p exists and is not a link. Move it away and run this again." >&2; exit 1; fi
  ln -s "../../$d" "$p"
  made=$((made + 1))
done
echo "skill links in .claude/skills: $made made, $ok already there"

if command -v claude >/dev/null 2>&1; then
  echo "claude found: $(command -v claude)"
else
  echo "claude is not on PATH. Install Claude Code with one of:"
  echo "  curl -fsSL https://claude.ai/install.sh | bash"
  echo "  npm install -g @anthropic-ai/claude-code"
fi
