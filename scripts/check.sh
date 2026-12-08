#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

echo "Checking bash script syntax..."
for script in scripts/*.sh; do
  bash -n "$script"
done

echo "Checking required repository files..."
for required_file in index.html server.js package.json README.md LICENSE .gitignore .env.example assets/bizdial-banner.svg; do
  if [ ! -s "$required_file" ]; then
    echo "Error: Missing or empty required file: $required_file" >&2
    exit 1
  fi
done

echo "Running npm lint and build checks..."
npm run lint
npm run build

echo "All checks passed."
