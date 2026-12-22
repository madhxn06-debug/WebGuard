#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

cleanup() {
  echo ""
  echo "Stopping WebGuard services..."
  kill 0 2>/dev/null || true
}
trap cleanup EXIT INT TERM

echo "Starting WebGuard FastAPI Backend on http://127.0.0.1:8001 ..."
(
  cd "${PROJECT_ROOT}/backend"
  source .venv/bin/activate
  exec uvicorn app.main:app --host 127.0.0.1 --port 8001 --reload
) &

echo "Starting WebGuard React Dashboard on http://127.0.0.1:5173 ..."
(
  cd "${PROJECT_ROOT}/frontend"
  exec npm run dev
) &

echo ""
echo "WebGuard is running!"
echo "  Dashboard: http://127.0.0.1:5173"
echo "  API Docs:  http://127.0.0.1:8001/docs"
echo "  Lab Site:  http://127.0.0.1:8000 (start separately with ./lab/start_lab.sh)"
echo "Press Ctrl+C to stop both services."
wait
