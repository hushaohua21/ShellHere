import AppKit

// Finder displays a dropped application as a file icon. Use a custom file
// icon so the circular outline and transparent corners survive that step.
func draw(_ pixels: Int) -> NSBitmapImageRep {
    let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: pixels, pixelsHigh: pixels,
        bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false,
        colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
    NSGraphicsContext.saveGraphicsState()
    defer { NSGraphicsContext.restoreGraphicsState() }
    NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)!
    let scale = CGFloat(pixels) / 64
    NSGraphicsContext.current!.cgContext.scaleBy(x: scale, y: scale)

    func gray(_ value: CGFloat, _ opacity: CGFloat) -> NSColor {
        NSColor(srgbRed: value, green: value, blue: value, alpha: opacity)
    }
    let bounds = NSRect(x: 0, y: 0, width: 64, height: 64)
    let rim = NSBezierPath(ovalIn: bounds)
    let gradient = NSGradient(colorsAndLocations:
        (gray(0.69, 0.64), 0), (gray(0.58, 0.44), 0.04), (gray(0.49, 0.36), 0.21),
        (gray(0.51, 0.36), 0.75), (gray(0.58, 0.44), 0.96), (gray(0.69, 0.64), 1))!
    gradient.draw(in: rim, angle: -90)

    NSGraphicsContext.saveGraphicsState()
    let border = NSBezierPath(ovalIn: bounds.insetBy(dx: 1.45, dy: 1.45))
    border.append(rim)
    border.windingRule = .evenOdd
    border.addClip()
    NSGradient(colorsAndLocations: (gray(1, 0.22), 0), (gray(0, 0.32), 0.5),
               (gray(1, 0.22), 1))!.draw(in: bounds, angle: -90)
    NSGraphicsContext.restoreGraphicsState()

    let prompt = NSBezierPath()
    prompt.move(to: NSPoint(x: 17, y: 43))
    prompt.line(to: NSPoint(x: 30, y: 32))
    prompt.line(to: NSPoint(x: 17, y: 21))
    prompt.move(to: NSPoint(x: 33, y: 21))
    prompt.line(to: NSPoint(x: 48, y: 21))
    prompt.lineCapStyle = .round
    prompt.lineJoinStyle = .round
    prompt.lineWidth = pixels <= 32 ? 4.6 : 3.25
    NSColor.white.setStroke()
    prompt.stroke()
    return rep
}

if CommandLine.arguments.count == 3, CommandLine.arguments[1] == "--preview" {
    let output = URL(fileURLWithPath: CommandLine.arguments[2])
    try draw(96).representation(using: .png, properties: [:])!.write(to: output)
    exit(0)
}
guard CommandLine.arguments.count == 2 else {
    print("Usage: swift Scripts/ToolbarIcon.swift /path/to/ShellHere.app | --preview icon.png")
    exit(1)
}
let app = URL(fileURLWithPath: CommandLine.arguments[1]).path
guard Bundle(path: app)?.bundleIdentifier == "local.shellhere.launcher" else {
    fatalError("Expected the path to ShellHere.app")
}
let icon = NSImage(size: NSSize(width: 512, height: 512))
for pixels in [16, 32, 64, 128, 256, 512, 1024] {
    let rep = draw(pixels)
    rep.size = icon.size
    icon.addRepresentation(rep)
}
guard NSWorkspace.shared.setIcon(icon, forFile: app, options: []) else {
    fatalError("Cannot apply Finder icon to \(app)")
}
NSWorkspace.shared.noteFileSystemChanged(app)
