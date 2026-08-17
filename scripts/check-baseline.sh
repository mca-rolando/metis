#!/usr/bin/env bash
set -Eeuo pipefail
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
cd "$ROOT_DIR"

required=(
  "AGENTS.md"
  "README.md"
  "docs/INVARIANTS.md"
  "docs/specification/METIS_Architecture_Functional_Specification_v1.0.md"
  "docs/review/CODEX_ARCHITECTURE_REVIEW_PROMPT.md"
)

for f in "${required[@]}"; do
  [[ -f "$f" ]] || { echo "MISSING: $f" >&2; exit 1; }
done

git diff --check 2>/dev/null || true

echo "Baseline files: OK"
echo "Storyboards/diagrams: $(find docs/specification/assets -type f 2>/dev/null | wc -l) files"
