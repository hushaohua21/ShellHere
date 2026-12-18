#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
app="build/ShellHere.app"
contents="$app/Contents"
mkdir -p "$contents/MacOS" "$contents/Resources"
plutil -lint Resources/Info.plist
cp Resources/Info.plist "$contents/Info.plist"
xcrun actool "$PWD/Resources/AppIcon.icon" --compile "$PWD/$contents/Resources" \
    --app-icon AppIcon --platform macosx --target-device mac \
    --minimum-deployment-target 13.0 --output-partial-info-plist "$PWD/build/assets.plist" \
    --output-format human-readable-text --warnings --errors --notices
/usr/libexec/PlistBuddy -c 'Merge build/assets.plist' "$contents/Info.plist"
xcrun swiftc -swift-version 6 -O -target "$(uname -m)-apple-macos13.0" \
    Sources/*.swift -o "$contents/MacOS/ShellHere"
codesign --force --sign - "$app"
codesign --verify --strict --verbose "$app"
echo "$PWD/$app"
