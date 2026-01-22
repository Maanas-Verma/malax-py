#!/usr/bin/env bash
set -e

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
BACKEND_DIR="$ROOT_DIR/backend"
DIST_DIR="$BACKEND_DIR/dist"
OUTPUT_DIR="$ROOT_DIR/app/MacMenubarApp/Resources"

echo "→ Building backend with PyInstaller..."

cd "$BACKEND_DIR"

if [ ! -d ".venv" ]; then
  echo "Missing .venv. Create it first."
  exit 1
fi

source .venv/bin/activate

pip install --upgrade pyinstaller

pyinstaller \
  --onefile \
  --name backend \
  --clean \
  main.py

mkdir -p "$OUTPUT_DIR"
cp "$DIST_DIR/backend" "$OUTPUT_DIR/backend"

echo "✓ Backend binary copied to app resources:"
echo "  $OUTPUT_DIR/backend"