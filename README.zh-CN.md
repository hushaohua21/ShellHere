<p align="center">
  <img src="docs/ShellHere.png" width="96" alt="ShellHere">
</p>

# ShellHere

[English](README.md) · **简体中文**

[![构建与测试](https://github.com/hushaohua21/ShellHere/actions/workflows/build.yml/badge.svg)](https://github.com/hushaohua21/ShellHere/actions/workflows/build.yml)
[![许可证 MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

在访达（Finder）工具栏点一下，就能在当前文件夹打开 macOS 自带的「终端」。

例如，你正在浏览 `~/Projects`，选中了里面的 `ShellHere` 子文件夹。点击工具栏按钮，终端会在 `~/Projects` 打开。想直接进入子文件夹，把它拖到应用图标上即可。

## 从源码安装

ShellHere 的最低系统版本为 **macOS 13**。构建需要 **Xcode 26 或更高版本**，请先将命令行工具切换到对应的 Xcode。项目使用 Swift 和 AppKit，无第三方依赖。

```sh
git clone https://github.com/hushaohua21/ShellHere.git
cd ShellHere
./build.sh
open -R build/ShellHere.app
```

1. 将访达中选中的应用复制到固定位置，例如 `~/Applications/`。构建产物适用于本机架构，使用本地临时签名，未经公证。
2. 从安装位置按住 **⌘ Command**，将 `ShellHere.app` 拖到[访达工具栏](https://support.apple.com/zh-cn/guide/mac-help/mchlp3011/mac)。看到绿色加号后松开。
3. 进入一个文件夹，点击新按钮。系统询问是否允许 ShellHere 控制「访达」时，选择「允许」。在终端输入 `pwd` 即可核对路径。

## 终端会在哪个目录打开？

| 操作 | 工作目录 |
| --- | --- |
| 点击工具栏按钮 | 最前方访达窗口的当前标签页目录，忽略选中的文件或子文件夹 |
| 没有打开的访达窗口时启动 ShellHere | 桌面 |
| 将一个或多个文件夹拖到应用图标上 | 拖入的各个文件夹 |

ShellHere 通过 AppleScript 向访达查询当前路径。拖入文件夹时会跳过查询。应用通过 `NSWorkspace` 将目录 URL 直接交给系统终端，路径里的空格、单引号和中文都无需手动转义。交接完成后，ShellHere 会自动退出。

## 常见问题

- **拒绝授权后如何恢复？** 前往「系统设置 → 隐私与安全性 → 自动化」，打开 ShellHere 下的「访达」权限。重新构建后，系统可能再次请求授权。
- **为什么找不到目录？** 「最近使用」等视图可能没有对应的实际目录，请先进入一个文件夹。
- **应用支持哪些语言？** 目前应用内提示和自动化权限说明使用简体中文。

## 可选的圆形图标

<img src="docs/ToolbarIcon.png" width="48" alt="圆形工具栏图标">

应用放到固定位置后，在仓库根目录运行以下命令。请按实际安装位置调整路径。

```sh
xcrun swift Scripts/ToolbarIcon.swift "$HOME/Applications/ShellHere.app"
```

圆形图标是静态的，也会显示在访达文件列表中。它依赖访达元数据，复制应用后可能需要重新设置。要恢复默认图标，在访达中选中应用，按 **⌘I**，选中简介窗口左上角的图标后按 **Delete**。

构建脚本会对原始应用执行 `codesign --verify --strict`。自定图标会添加额外的访达元数据，导致严格检查失败。设置图标后，请用 `codesign --verify "$HOME/Applications/ShellHere.app"` 验证安装副本。

## 卸载

按住 **⌘ Command** 将按钮拖出工具栏，再将 `ShellHere.app` 移到废纸篓。

## 参与贡献

运行 `./Scripts/test.sh` 可检查目录校验和图标渲染。访达手动测试步骤和问题反馈方式见[贡献指南](CONTRIBUTING.md)。欢迎使用中文或英文参与。

## 许可证

[MIT](LICENSE)
