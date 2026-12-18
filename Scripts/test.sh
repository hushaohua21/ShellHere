#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."

mkdir -p build
xcrun swiftc -swift-version 6 Sources/Folder.swift Tests/FolderTests.swift -o build/FolderTests
build/FolderTests
xcrun swift Scripts/ToolbarIcon.swift --preview build/ToolbarIcon.png
test -s build/ToolbarIcon.png
