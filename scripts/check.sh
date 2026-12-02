#!/usr/bin/env bash
# Run Keep Open's full verification suite from the repo root.
set -euo pipefail

ROOT="$(git -C "$(dirname "$0")/.." rev-parse --show-toplevel)"
cd "$ROOT"

swift build
swift test
./scripts/secrets-scan.sh
./scripts/semgrep.sh
