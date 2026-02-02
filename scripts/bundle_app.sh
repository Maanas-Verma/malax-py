#!/usr/bin/env bash
set -e

# Configuration
APP_NAME="malax-py"
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
BUILD_DIR="$ROOT_DIR/.build/release"
STAGING_DIR="$ROOT_DIR/.staging"
APP_BUNDLE="$STAGING_DIR/$APP_NAME.app"
CONTENTS_DIR="$APP_BUNDLE/Contents"
MACOS_DIR="$CONTENTS_DIR/MacOS"
RESOURCES_DIR="$CONTENTS_DIR/Resources"
DIST_DIR="$ROOT_DIR/backend/dist"

echo "🚀 Starting Bundle Process for $APP_NAME"

# 1. Clean up
rm -rf "$STAGING_DIR"
mkdir -p "$MACOS_DIR"
mkdir -p "$RESOURCES_DIR"

# 2. Build Backend
echo "📦 Building Backend..."
bash "$ROOT_DIR/scripts/build_backend.sh"

# 3. Build Frontend (Swift)
echo "🍏 Building Frontend..."
cd "$ROOT_DIR"
swift build -c release --arch arm64

# 4. Copy Binaries
echo "📂 Assembling App Bundle..."
# Swift app binary
cp "$BUILD_DIR/malax-py" "$MACOS_DIR/malax-py"
# Backend binary
cp "$DIST_DIR/backend" "$RESOURCES_DIR/backend"
chmod +x "$RESOURCES_DIR/backend"

# 5. Create Info.plist
cat <<EOF > "$CONTENTS_DIR/Info.plist"
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleExecutable</key>
    <string>malax-py</string>
    <key>CFBundleIdentifier</key>
    <string>com.maanas.malax-py</string>
    <key>CFBundleName</key>
    <string>malax-py</string>
    <key>CFBundleShortVersionString</key>
    <string>1.0</string>
    <key>CFBundleVersion</key>
    <string>1</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>LSUIElement</key>
    <true/>
</dict>
</plist>
EOF

# 5.5 Sign the App
echo "🔏 Signing App Bundle..."
codesign --force --deep --sign - --entitlements "$ROOT_DIR/Entitlements.plist" "$APP_BUNDLE"

# 6. Create DMG
DMG_NAME="$APP_NAME.dmg"
DMG_PATH="$ROOT_DIR/$DMG_NAME"

echo "💿 Creating DMG at $DMG_PATH..."
rm -f "$DMG_PATH"

hdiutil create \
  -volname "$APP_NAME" \
  -srcfolder "$APP_BUNDLE" \
  -ov \
  -format UDZO \
  "$DMG_PATH"

echo "✅ DMG Created Successfully: $DMG_PATH"
echo "To install, open the DMG and drag $APP_NAME to your Applications folder."
