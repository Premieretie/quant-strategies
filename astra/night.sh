#!/usr/bin/env bash
# One headless night run of the Astra desk in Claude Code.
# ASTRA_EFFORT     = low | medium | high | xhigh (default) | max
# ASTRA_MODEL      = Claude model (default claude-opus-5-5)
# ASTRA_BUDGET_USD = optional spending cap for the run, in dollars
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
MODEL="${ASTRA_MODEL:-claude-opus-5-5}"

DATE="$(date +%F)"
OUT="out/astra/$DATE"
mkdir -p "$OUT"

# dontAsk: headless, so anything not allowed in .claude/settings.json is refused instead of waiting for a human.
ARGS=(-p --model "$MODEL" --effort "$EFFORT" --permission-mode dontAsk)
if [ -n "${ASTRA_BUDGET_USD:-}" ]; then ARGS+=(--max-budget-usd "$ASTRA_BUDGET_USD"); fi

echo "Astra night run $DATE, $MODEL, effort $EFFORT. Output in $OUT/"
{ printf "Today's date: %s\n\n" "$DATE"; cat astra/night.md; } | claude "${ARGS[@]}" | tee "$OUT/last_message.md"
