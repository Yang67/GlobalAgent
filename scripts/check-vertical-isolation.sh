#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

if rg -n 'kbot-insurance|projects/insurance|insurance-sim' projects/crossborder \
  --glob '*.go' --glob 'go.mod'; then
  echo "crossborder project must not reference the insurance module" >&2
  exit 1
fi

echo "vertical project isolation check passed"
