#!/bin/bash
set -euo pipefail
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_DIR"
CONFIGURATION=release
APP_PATH="$PROJECT_DIR/build/PathGlint.app"
case "${1:-}" in
    '') [[ $# -eq 0 ]] || exit 2 ;;
    --debug) [[ $# -eq 1 ]] || exit 2; CONFIGURATION=debug; APP_PATH="$PROJECT_DIR/build/debug/PathGlint.app" ;;
    *) printf '%s\n' 'Usage: scripts/build-app.sh [--debug]' >&2; exit 2 ;;
esac
rm -rf "$APP_PATH"
swift build -c "$CONFIGURATION"
BINARY_DIR="$(swift build -c "$CONFIGURATION" --show-bin-path)"
mkdir -p "$APP_PATH/Contents/MacOS" "$APP_PATH/Contents/Resources"
cp "$BINARY_DIR/OilFind" "$APP_PATH/Contents/MacOS/PathGlint"
if [[ "$CONFIGURATION" == release ]]; then
    # Release bundles omit debug symbols containing local source paths.
    strip -S "$APP_PATH/Contents/MacOS/PathGlint"
fi
cp "Resources/Info.plist" "$APP_PATH/Contents/Info.plist"
cp LICENSE "$APP_PATH/Contents/Resources/LICENSE"
if [[ "$CONFIGURATION" == debug ]]; then
    python3 - "$APP_PATH/Contents/Info.plist" <<'PY'
import plistlib, sys
path = sys.argv[1]
with open(path, 'rb') as source:
    info = plistlib.load(source)
info['CFBundleIdentifier'] += '.debug'
info['CFBundleName'] = 'PathGlint Debug'
info['CFBundleDisplayName'] = 'PathGlint Debug'
info.pop('CFBundleURLTypes', None)
with open(path, 'wb') as target:
    plistlib.dump(info, target)
PY
fi
if [[ -f "Resources/AppIcon.icns" ]]; then
    cp "Resources/AppIcon.icns" "$APP_PATH/Contents/Resources/AppIcon.icns"
fi
# Copy only resource bundles declared by the active package, including optional targets.
swift package describe --type json | python3 -c '
import json, pathlib, shutil, sys
package = json.load(sys.stdin)
binary, resources = map(pathlib.Path, sys.argv[1:])
for old in resources.glob(package["name"] + "_*.bundle"):
    shutil.rmtree(old)
for target in package["targets"]:
    if target.get("resources"):
        name = package["name"] + "_" + target["c99name"] + ".bundle"
        shutil.copytree(binary / name, resources / name)
' "$BINARY_DIR" "$APP_PATH/Contents/Resources"
# Keep Finder and file-provider metadata out of the freshly assembled app.
xattr -cr "$APP_PATH"
if [[ "$CONFIGURATION" == debug ]]; then
    codesign --force --sign - --identifier com.bilical.pathglint.debug "$APP_PATH"
elif [[ -n "${PATHGLINT_SIGN_IDENTITY:-}" ]]; then
    codesign --force --sign "$PATHGLINT_SIGN_IDENTITY" --identifier com.bilical.pathglint --options runtime --timestamp "$APP_PATH"
else
    codesign --force --sign - --identifier com.bilical.pathglint "$APP_PATH"
fi
if [[ "$CONFIGURATION" == debug ]]; then
    python3 Tests/Scripts/test_debug_launch.py "$APP_PATH"
fi
printf '%s\n' "$APP_PATH"
