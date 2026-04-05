#!/bin/zsh

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
DEVELOPER_DIR="${DEVELOPER_DIR:-/Applications/Xcode.app/Contents/Developer}"
PROJECT_DIR="$ROOT_DIR/safari"
APP_NAME="Video Speed Control"
APP_BUNDLE_ID="com.ruo.videospeedcontrol"
XCODE_PROJECT="$PROJECT_DIR/$APP_NAME/$APP_NAME.xcodeproj"
XCODE_SCHEME="$APP_NAME"
DERIVED_DATA_DIR="$ROOT_DIR/build/DerivedData"
STAGING_DIR="$ROOT_DIR/build/web-extension-source"
DIST_DIR="$ROOT_DIR/dist"

if [[ ! -d "$DEVELOPER_DIR" ]]; then
  echo "Xcode developer directory not found: $DEVELOPER_DIR" >&2
  exit 1
fi

mkdir -p "$DIST_DIR"
rm -rf "$PROJECT_DIR" "$DERIVED_DATA_DIR" "$STAGING_DIR"
mkdir -p "$STAGING_DIR"

export DEVELOPER_DIR

# Build Safari from a clean source snapshot so generated folders do not get
# embedded back into the extension resources.
cp "$ROOT_DIR/manifest.json" "$STAGING_DIR/"
cp "$ROOT_DIR/background.js" "$STAGING_DIR/"
cp -R "$ROOT_DIR/data" "$STAGING_DIR/"
cp -R "$ROOT_DIR/lib" "$STAGING_DIR/"

xcrun safari-web-extension-converter \
  "$STAGING_DIR" \
  --project-location "$PROJECT_DIR" \
  --app-name "$APP_NAME" \
  --bundle-identifier "$APP_BUNDLE_ID" \
  --macos-only \
  --no-open \
  --no-prompt \
  --force

# Xcode 26.2's generated macOS-only project can emit a parent bundle id based on
# the product name instead of the provided bundle id. Normalize it so the app and
# extension identifiers are valid for embedding.
perl -0pi -e "s/com\\.ruo\\.Video-Speed-Control/$APP_BUNDLE_ID/g" "$XCODE_PROJECT/project.pbxproj"

xcodebuild \
  -project "$XCODE_PROJECT" \
  -scheme "$XCODE_SCHEME" \
  -configuration Release \
  -destination "platform=macOS" \
  -derivedDataPath "$DERIVED_DATA_DIR" \
  build

APP_PATH="$DERIVED_DATA_DIR/Build/Products/Release/$APP_NAME.app"
ZIP_PATH="$DIST_DIR/$APP_NAME-macOS-unsigned.zip"

if [[ ! -d "$APP_PATH" ]]; then
  echo "Built app not found: $APP_PATH" >&2
  exit 1
fi

rm -f "$ZIP_PATH"
ditto -c -k --sequesterRsrc --keepParent "$APP_PATH" "$ZIP_PATH"

echo "Built app: $APP_PATH"
echo "Packaged zip: $ZIP_PATH"
