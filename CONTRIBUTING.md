# Contributing to ShellHere · 参与贡献

English and Chinese are both welcome. 欢迎使用中文或英文。

## Report a bug · 反馈问题

[Open an issue](https://github.com/hushaohua21/ShellHere/issues/new/choose) with your macOS version, Mac architecture, ShellHere version, steps, expected result and actual result. Replace personal paths in screenshots or logs with examples.

[提交问题](https://github.com/hushaohua21/ShellHere/issues/new/choose)时，请注明 macOS 版本、芯片架构、ShellHere 版本、复现步骤、预期和实际结果。请将截图或日志里的私人路径替换为示例路径。

## Build and test · 构建与测试

Use Xcode 26 or later. Run both commands from the project root. The tests use temporary folders and render an icon preview without launching Terminal or requesting Finder access.

使用 Xcode 26 或更高版本，在项目根目录运行以下命令。测试会创建临时目录并渲染图标预览，不会启动终端或申请访达权限。

```sh
./build.sh
./Scripts/test.sh
```

For Finder changes, install the new build using the [setup guide](README.md) and verify each path with `pwd`. 修改访达相关逻辑后，请按[安装说明](README.zh-CN.md)安装新版本，用 `pwd` 核对以下场景。

| Check · 操作 | Expected · 预期 |
| --- | --- |
| Select a subfolder and click the button · 选中子文件夹后点击按钮 | Parent folder · 当前窗口目录 |
| Switch Finder tabs and click again · 切换标签页后再点击 | Active tab's folder · 当前标签页目录 |
| Launch with no Finder windows · 关闭所有访达窗口后启动 | Desktop · 桌面 |
| Drop a folder named `测试 ShellHere's #1 & 2` · 拖入同名文件夹 | That exact folder · 拖入的目录 |

## Pull requests · 提交改动

Fork the repo, create a branch and keep each pull request focused on one change. Explain the user-visible effect and list the checks you ran. Update both READMEs if usage changes. Keep generated files in `build/`.

请先 Fork 仓库并创建分支。每个拉取请求集中处理一项改动，写明用户可见的变化及已完成的测试。用法有变化时，请同步更新中英文 README。生成的文件请放在 `build/` 下。
