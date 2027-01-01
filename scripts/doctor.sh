#!/bin/sh
set -eu
if [ "$(uname -s)" != Darwin ]; then
    echo 'Runner prerequisite: macOS is required for SwiftUI and IOBluetooth.' >&2
    exit 1
fi
cd "$(dirname "$0")/.."
minimum=$(sed -nE 's/.*\.macOS\(\.v([0-9]+)\).*/\1/p' Package.swift)
if [ -z "$minimum" ]; then
    echo 'Runner prerequisite: Package.swift does not name a minimum macOS version.' >&2
    exit 1
fi
if [ "$(sw_vers -productVersion | cut -d. -f1)" -lt "$minimum" ]; then
    echo "Runner prerequisite: macOS $minimum or later is required for SwiftUI and IOBluetooth." >&2
    exit 1
fi
for tool in swift xcrun sips iconutil codesign plutil; do
    if ! command -v "$tool" >/dev/null 2>&1; then
        echo "Runner prerequisite: missing $tool. Install Xcode or Command Line Tools and select it with xcode-select." >&2
        exit 1
    fi
done
xcrun --find swift >/dev/null
swift --version
swift package dump-package >/dev/null
