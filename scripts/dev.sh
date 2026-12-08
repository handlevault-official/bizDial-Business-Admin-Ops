#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

if [ -f .env ]; then
  set -a
  # shellcheck disable=SC1091
  source .env
  set +a
fi

export PORT="${PORT:-3000}"

if [ ! -d node_modules ]; then
  echo "Dependencies not found; installing..."
  npm install
fi

echo "Starting HandleVault BizAdmin & Ops Wheel on http://0.0.0.0:${PORT}..."
exec npm run dev
