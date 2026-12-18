import AppKit

enum LauncherError: LocalizedError {
    case permissionDenied
    case noFolder
    case finder(String)
    case terminalMissing

    var errorDescription: String? {
        switch self {
        case .permissionDenied:
            return "请在「系统设置」→「隐私与安全性」→「自动化」中，允许 ShellHere 控制「访达」，然后重新点击工具栏图标。"
        case .noFolder:
            return "请先在「访达」中打开一个实际存在的文件夹，再试一次。"
        case .finder(let message):
            return "无法读取「访达」窗口。\n\(message)"
        case .terminalMissing:
            return "未找到 macOS 自带的「终端」应用。"
        }
    }
}

enum Folder {
    // Finder's target follows the active tab, independently of the selection.
    static let finderSource = """
        tell application id "com.apple.finder"
            if (count of Finder windows) is 0 then
                return POSIX path of (desktop as alias)
            end if
            set currentFolder to target of front Finder window
            return POSIX path of (currentFolder as alias)
        end tell
        """

    static func current() throws -> URL {
        guard let script = NSAppleScript(source: finderSource) else {
            throw LauncherError.finder("无法创建 AppleScript。")
        }
        var error: NSDictionary?
        let result = script.executeAndReturnError(&error)
        if let error {
            switch error[NSAppleScript.errorNumber] as? Int {
            case -1743: throw LauncherError.permissionDenied
            case -1700, -1728: throw LauncherError.noFolder
            default:
                throw LauncherError.finder(error[NSAppleScript.errorMessage] as? String ?? "请稍后重试。")
            }
        }
        guard let path = result.stringValue, path.hasPrefix("/") else {
            throw LauncherError.noFolder
        }
        return URL(fileURLWithPath: path, isDirectory: true)
    }

    static func validate(_ url: URL) throws {
        var isDirectory: ObjCBool = false
        guard url.isFileURL,
              FileManager.default.fileExists(atPath: url.path, isDirectory: &isDirectory),
              isDirectory.boolValue else {
            throw LauncherError.noFolder
        }
    }
}
