<p align="center">
  <img src="docs/ShellHere.png" width="96" alt="ShellHere">
</p>

# ShellHere

**English** · [简体中文](README.zh-CN.md)

[![Build and test](https://github.com/hushaohua21/ShellHere/actions/workflows/build.yml/badge.svg)](https://github.com/hushaohua21/ShellHere/actions/workflows/build.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

Open macOS Terminal in the folder you're viewing with one click in the Finder toolbar.

If you're browsing `~/Projects` and select the `ShellHere` subfolder, the toolbar button opens Terminal in `~/Projects`. To open the subfolder itself, drag it onto the app icon.

## Install from source

ShellHere targets **macOS 13 or later**. Building requires **Xcode 26 or later** with its command-line tools selected. The build uses Swift and AppKit with no third-party dependencies.

```sh
git clone https://github.com/hushaohua21/ShellHere.git
cd ShellHere
./build.sh
open -R build/ShellHere.app
```

1. Copy the highlighted app to a permanent location such as `~/Applications/`. The build is for your Mac's architecture, signed locally and unnotarized.
2. From that location, hold **⌘ Command** and drag `ShellHere.app` to the [Finder toolbar](https://support.apple.com/guide/mac-help/mchlp3011/mac). Release when the green plus appears.
3. Open a folder and click the new button. Allow ShellHere to control Finder when prompted. Type `pwd` in Terminal to check the path.

## How it picks a folder

| Action | Terminal opens in |
| --- | --- |
| Click the toolbar button | The active tab of the front Finder window, regardless of the selection |
| Launch ShellHere with no Finder windows open | Your Desktop |
| Drop one or more folders onto the app icon | The folders you dropped |

ShellHere uses AppleScript to ask Finder for the current folder. Dropped folders skip this step. It passes folder URLs directly to Apple's Terminal through `NSWorkspace`, so spaces, apostrophes and non-ASCII characters need no shell escaping. ShellHere exits after the handoff.

## Troubleshooting

- **Access denied** — In **System Settings → Privacy & Security → Automation**, enable Finder under ShellHere. macOS may ask again after a rebuild.
- **No folder found** — Open a real folder first. Views such as Recents may have no corresponding directory.
- **Chinese alerts** — The app's own messages and permission description are currently in Simplified Chinese.

## Optional round icon

<img src="docs/ToolbarIcon.png" width="48" alt="Round toolbar icon">

After copying the app, run this from the repository root, adjusting the path if needed.

```sh
xcrun swift Scripts/ToolbarIcon.swift "$HOME/Applications/ShellHere.app"
```

The static icon also appears in Finder lists. It uses Finder metadata, so you may need to reapply it after copying the app. To restore the default icon, select the app, press **⌘I**, select the icon at the top left and press **Delete**.

The build script checks the original bundle with `codesign --verify --strict`. The custom icon adds metadata that strict verification rejects. For the customized copy, use `codesign --verify "$HOME/Applications/ShellHere.app"`.

## Uninstall

Hold **⌘ Command** and drag the button off the toolbar, then move `ShellHere.app` to the Trash.

## Contributing

Run `./Scripts/test.sh` to check folder validation and icon rendering. See the [contribution guide](CONTRIBUTING.md) for Finder tests and how to report an issue. English and Chinese are both welcome.

## License

[MIT](LICENSE)
