#!/usr/bin/env bash
# Interactive Astra desk in Claude Code.
# ASTRA_EFFORT = low | medium | high | xhigh (default) | max
# ASTRA_MODEL  = Claude model (default claude-opus-5-5)
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if ! command -v claude >/dev/null 2>&1; then
  echo "claude is not installed. Install Claude Code with one of:" >&2
  echo "  curl -fsSL https://claude.ai/install.sh | bash" >&2
  echo "  npm install -g @anthropic-ai/claude-code" >&2
  exit 1
fi

EFFORT="${ASTRA_EFFORT:-xhigh}"
case "$EFFORT" in
  low|medium|high|xhigh|max) ;;
  *) echo "ASTRA_EFFORT must be low, medium, high, xhigh or max (got '$EFFORT')." >&2; exit 1 ;;
esac

exec claude --model "${ASTRA_MODEL:-claude-opus-5-5}" --effort "$EFFORT" "$@"
