#!/usr/bin/env bash
set -e

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
BACKEND_DIR="$ROOT_DIR/backend"
DIST_DIR="$BACKEND_DIR/dist"
# We will just rely on the DIST_DIR/backend being there. The bundling script will move it.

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
  --collect-all mlx \
  --hidden-import mlx_lm \
  main.py

echo "✓ Backend binary built at:"
echo "  $DIST_DIR/backend"