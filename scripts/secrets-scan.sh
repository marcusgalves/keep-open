#!/usr/bin/env bash
# Scan Keep Open's non-ignored working tree with betterleaks.
set -euo pipefail

if ! command -v betterleaks >/dev/null 2>&1; then
  echo "betterleaks not found; install with: brew install betterleaks" >&2
  exit 1
fi

ROOT="$(git -C "$(dirname "$0")/.." rev-parse --show-toplevel)"
BASELINE="$ROOT/.betterleaks-baseline.json"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

python3 - "$ROOT" "$TMP" <<'PY'
import os, shutil, subprocess, sys
root, dst = sys.argv[1], sys.argv[2]
out = subprocess.check_output(["git", "-C", root, "ls-files", "-z", "--cached", "--others", "--exclude-standard"])
for rel in out.split(b"\0"):
    if not rel:
        continue
    r = os.fsdecode(rel)
    src = os.path.join(root, r)
    if os.path.isfile(src) and not os.path.islink(src):
        target = os.path.join(dst, r)
        os.makedirs(os.path.dirname(target), exist_ok=True)
        shutil.copy2(src, target)
PY

ARGS=(dir --no-banner --redact)
if [[ -f "$BASELINE" ]]; then
  ARGS+=(--baseline-path "$BASELINE")
fi

(cd "$TMP" && exec betterleaks "${ARGS[@]}" .)
