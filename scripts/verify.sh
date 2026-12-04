#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
sh scripts/doctor.sh
if git grep -n -I -E '(^|[^0-9A-Fa-f])[0-9A-Fa-f][014589CcDd]((:[0-9A-Fa-f]{2}){5}|(-[0-9A-Fa-f]{2}){5})([^0-9A-Fa-f]|$)'; then
    echo 'Non-locally-administered MAC address found in tracked files.' >&2
    exit 1
else
    status=$?
    if [ "$status" -ne 1 ]; then
        exit "$status"
    fi
fi
swift test
sh scripts/build-app.sh
plutil -lint 'dist/Quiet Control.app/Contents/Info.plist'
codesign --verify --strict 'dist/Quiet Control.app'
test -s 'dist/Quiet Control.app/Contents/Resources/AppIcon.icns'
git diff --check
