#!/usr/bin/env bash
set -Eeuo pipefail
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
PROMPT_FILE="$ROOT_DIR/docs/review/CODEX_ARCHITECTURE_REVIEW_PROMPT.md"

command -v codex >/dev/null 2>&1 || {
  echo "ERROR: Codex CLI is not installed or not in PATH." >&2
  exit 1
}

[[ -f "$PROMPT_FILE" ]] || {
  echo "ERROR: Review prompt not found: $PROMPT_FILE" >&2
  exit 1
}

cd "$ROOT_DIR"
echo "Starting METIS read-only architecture review..."
echo "Repository: $ROOT_DIR"
echo "Codex: $(codex --version 2>/dev/null || echo installed)"
echo

exec codex \
  --sandbox read-only \
  --ask-for-approval on-request \
  -C "$ROOT_DIR" \
  "$(cat "$PROMPT_FILE")"
