import Foundation

@main
struct FolderTests {
    enum Failure: Error {
        case acceptedInvalidFolder(URL)
    }

    static func expectInvalid(_ url: URL) throws {
        do {
            try Folder.validate(url)
            throw Failure.acceptedInvalidFolder(url)
        } catch LauncherError.noFolder {
            // Expected for files, missing paths and non-file URLs.
        }
    }

    static func main() throws {
        let manager = FileManager.default
        let root = manager.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        try manager.createDirectory(at: root, withIntermediateDirectories: false)
        defer { try? manager.removeItem(at: root) }

        let folder = root.appendingPathComponent("测试 ShellHere's #1 & 2")
        try manager.createDirectory(at: folder, withIntermediateDirectories: false)
        try Folder.validate(folder)

        let file = folder.appendingPathComponent("file.txt")
        try Data().write(to: file)
        try expectInvalid(file)
        try expectInvalid(root.appendingPathComponent("missing"))
        try expectInvalid(URL(string: "https://example.org/")!)
        print("Folder validation passed.")
    }
}
