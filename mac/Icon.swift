// Draws the app icon (filament spool + water drop) as PNG files.
// Usage: swift Icon.swift <outdir>
import AppKit

func draw(_ px: Int) -> Data {
    let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: px, pixelsHigh: px, bitsPerSample: 8,
                               samplesPerPixel: 4, hasAlpha: true, isPlanar: false,
                               colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
    let g = NSGraphicsContext.current!.cgContext
    let s = CGFloat(px) / 256
    g.scaleBy(x: s, y: s)
    g.translateBy(x: 0, y: 256); g.scaleBy(x: 1, y: -1) // y down, like canvas
    let col = { (h: UInt32) in CGColor(red: CGFloat(h >> 16 & 255) / 255, green: CGFloat(h >> 8 & 255) / 255, blue: CGFloat(h & 255) / 255, alpha: 1) }
    let tile = CGPath(roundedRect: CGRect(x: 8, y: 8, width: 240, height: 240), cornerWidth: 54, cornerHeight: 54, transform: nil)
    g.saveGState(); g.addPath(tile); g.clip()
    let grad = CGGradient(colorsSpace: nil, colors: [col(0x1d2a33), col(0x0e1418)] as CFArray, locations: [0, 1])!
    g.drawLinearGradient(grad, start: CGPoint(x: 0, y: 0), end: CGPoint(x: 0, y: 256), options: [])
    g.restoreGState()
    func ring(_ r: CGFloat, _ c: CGColor) { g.setFillColor(c); g.fillEllipse(in: CGRect(x: 128 - r, y: 132 - r, width: 2 * r, height: 2 * r)) }
    ring(92, col(0xe8eef2)); ring(84, col(0xd9661f))
    g.setStrokeColor(CGColor(red: 0, green: 0, blue: 0, alpha: 0.18)); g.setLineWidth(2)
    for i in 0..<6 { let r = CGFloat(80 - i * 7); g.strokeEllipse(in: CGRect(x: 128 - r, y: 132 - r, width: 2 * r, height: 2 * r)) }
    ring(36, col(0xe8eef2)); ring(18, col(0x1d2a33))
    let d = CGMutablePath()
    d.move(to: CGPoint(x: 196, y: 30))
    d.addCurve(to: CGPoint(x: 232, y: 94), control1: CGPoint(x: 196, y: 30), control2: CGPoint(x: 232, y: 72))
    d.addArc(center: CGPoint(x: 196, y: 94), radius: 36, startAngle: 0, endAngle: .pi, clockwise: false)
    d.addCurve(to: CGPoint(x: 196, y: 30), control1: CGPoint(x: 160, y: 72), control2: CGPoint(x: 196, y: 30))
    d.closeSubpath()
    g.addPath(d); g.setFillColor(col(0x4fb0e6)); g.setStrokeColor(col(0x0e1418)); g.setLineWidth(6)
    g.drawPath(using: .fillStroke)
    NSGraphicsContext.restoreGraphicsState()
    return rep.representation(using: .png, properties: [:])!
}

let out = CommandLine.arguments.count > 1 ? CommandLine.arguments[1] : "."
for (name, px) in [("icon-180", 180), ("icon-192", 192), ("icon-512", 512), ("icon-1024", 1024)] {
    try! draw(px).write(to: URL(fileURLWithPath: "\(out)/\(name).png"))
}
