#!/usr/bin/env bash
set -e

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"

echo "→ Starting backend..."

cd "$ROOT_DIR/backend"
source .venv/bin/activate
python main.py &
BACKEND_PID=$!

sleep 2

echo "→ Opening Xcode project..."
open "$ROOT_DIR/app/MacMenubarApp.xcodeproj"

echo "Backend running with PID: $BACKEND_PID"
echo "Press Ctrl+C to stop."

trap "kill $BACKEND_PID" EXIT
wait
