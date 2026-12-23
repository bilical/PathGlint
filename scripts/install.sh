#!/bin/bash
set -euo pipefail
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
"$PROJECT_DIR/scripts/build-app.sh"
DEST="/Applications/PathGlint.app"
if [[ -e "$DEST" ]]; then
    printf '%s\n' "PathGlint is already installed. Quit it and move the existing app to Trash before copying the new build." >&2
    exit 1
fi
ditto "$PROJECT_DIR/build/PathGlint.app" "$DEST"
printf '%s\n' "Installed $DEST. Open it with Finder when ready."
