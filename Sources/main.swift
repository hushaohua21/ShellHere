import AppKit

@MainActor
final class AppDelegate: NSObject, NSApplicationDelegate {
    private var receivedFolders = false

    func application(_ application: NSApplication, open urls: [URL]) {
        receivedFolders = true
        launch { urls }
    }

    func applicationDidFinishLaunching(_ notification: Notification) {
        // Launch Services delivers dropped folders before this callback.
        if !receivedFolders {
            launch { [try Folder.current()] }
        }
    }

    private func launch(_ resolve: () throws -> [URL]) {
        do {
            let folders = try resolve()
            guard !folders.isEmpty else { throw LauncherError.noFolder }
            try folders.forEach(Folder.validate)
            let workspace = NSWorkspace.shared
            guard let terminal = workspace.urlForApplication(withBundleIdentifier: "com.apple.Terminal") else {
                throw LauncherError.terminalMissing
            }
            // Send directory URLs directly. No shell commands or quoting required.
            workspace.open(folders, withApplicationAt: terminal, configuration: .init()) { _, error in
                DispatchQueue.main.async {
                    self.finish(error)
                }
            }
        } catch {
            finish(error)
        }
    }

    private func finish(_ error: Error?) {
        if let error {
            NSApp.activate(ignoringOtherApps: true)
            let alert = NSAlert()
            alert.messageText = "无法在此处打开终端"
            alert.informativeText = error.localizedDescription
            alert.addButton(withTitle: "好")
            alert.runModal()
        }
        NSApp.terminate(nil)
    }
}

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.run()
