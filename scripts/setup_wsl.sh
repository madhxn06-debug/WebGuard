#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
echo "==> WebGuard WSL Setup"
echo "Project root: ${PROJECT_ROOT}"

echo "==> Checking Python & venv..."
cd "${PROJECT_ROOT}/backend"
if [ ! -d ".venv" ]; then
  python3 -m venv .venv
fi
source .venv/bin/activate
python -m pip install --upgrade pip
pip install -r requirements.txt

echo "==> Installing frontend dependencies..."
cd "${PROJECT_ROOT}/frontend"
if command -v npm >/dev/null 2>&1; then
  npm install
else
  echo "WARN: npm not found. Install Node.js 18+ in Ubuntu WSL or Windows to run the React dev server."
fi

echo "==> Setup complete!"
echo "Start lab website:   ./lab/start_lab.sh"
echo "Start full dev app:  ./scripts/run_dev.sh"
