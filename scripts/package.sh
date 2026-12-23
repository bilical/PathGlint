#!/bin/bash
set -euo pipefail
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
"$PROJECT_DIR/scripts/build-app.sh"
APP_PATH="$PROJECT_DIR/build/PathGlint.app"
ARCHIVE="$PROJECT_DIR/build/PathGlint.zip"
codesign --verify --deep --strict "$APP_PATH"
rm -f "$ARCHIVE"
ditto -c -k --sequesterRsrc --keepParent "$APP_PATH" "$ARCHIVE"
printf '%s\n' "$ARCHIVE"
