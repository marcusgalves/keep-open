#!/usr/bin/env bash
# Run Semgrep CE SAST scan on Keep Open.
set -euo pipefail

if ! command -v semgrep >/dev/null 2>&1; then
  echo "semgrep not found; install with: brew install semgrep" >&2
  exit 1
fi

ROOT="$(git -C "$(dirname "$0")/.." rev-parse --show-toplevel)"
cd "$ROOT"

# --config auto pulls rules from Semgrep Registry and is incompatible with --metrics=off.
exec semgrep scan \
  --config auto \
  --error \
  .
