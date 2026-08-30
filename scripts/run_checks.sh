#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "Running backend tests..."
cd "$ROOT/backend"
PYTHONPATH=. python -m pytest -q

echo "Running backend smoke test..."
PYTHONPATH=. python scripts/smoke_test.py

echo "Running frontend checks..."
cd "$ROOT/frontend"
npm run doctor
npm run typecheck
npm run build
npm run smoke

echo "Full check passed. Start the app with ./scripts/dev.sh or docker compose up --build."
