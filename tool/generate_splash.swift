// Run with swift tool/generate_splash.swift [preview.png].
import AppKit
import CoreGraphics
import CoreText
import ImageIO
import UniformTypeIdentifiers

let root = URL(fileURLWithPath: #filePath).deletingLastPathComponent().deletingLastPathComponent()
let ios = root.appendingPathComponent("ios/Runner/Assets.xcassets")
let android = root.appendingPathComponent("android/app/src/main/res")
let canvas = CGSize(width: 390, height: 844)
let lockupSide = 192
let systemIconSide = 288
let colorSpace = CGColorSpace(name: CGColorSpace.sRGB)!

guard let source = CGImageSourceCreateWithURL(
    root.appendingPathComponent("assets/images/logo.png") as CFURL, nil
), let logo = CGImageSourceCreateImageAtIndex(source, 0, nil) else {
    fatalError("Could not read assets/images/logo.png")
}

func color(_ hex: UInt32, opacity: CGFloat = 1) -> CGColor {
    CGColor(
        srgbRed: CGFloat((hex >> 16) & 255) / 255,
        green: CGFloat((hex >> 8) & 255) / 255,
        blue: CGFloat(hex & 255) / 255,
        alpha: opacity
    )
}

func gradient(_ colors: [CGColor], locations: [CGFloat]? = nil) -> CGGradient {
    CGGradient(colorsSpace: colorSpace, colors: colors as CFArray, locations: locations)!
}

func saveImage(
    width: Int, height: Int, scale: Int, to url: URL, type: UTType = .png,
    draw: (CGContext) -> Void
) {
    let context = CGContext(
        data: nil, width: width * scale, height: height * scale, bitsPerComponent: 8, bytesPerRow: 0,
        space: colorSpace, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
    )!
    context.scaleBy(x: CGFloat(scale), y: CGFloat(scale))
    context.interpolationQuality = .high
    draw(context)

    guard let destination = CGImageDestinationCreateWithURL(url as CFURL, type.identifier as CFString, 1, nil) else {
        fatalError("Could not create \(url.path)")
    }
    let options = type == .jpeg ? [kCGImageDestinationLossyCompressionQuality: 0.94] as CFDictionary : nil
    CGImageDestinationAddImage(destination, context.makeImage()!, options)
    precondition(CGImageDestinationFinalize(destination), "Could not save \(url.path)")
}

func drawBackdrop(_ context: CGContext) {
    context.drawLinearGradient(
        gradient([color(0x073B53), color(0x041E2D), color(0x07374D)]),
        start: CGPoint(x: 0, y: canvas.height), end: CGPoint(x: canvas.width, y: 330),
        options: [.drawsBeforeStartLocation, .drawsAfterEndLocation]
    )

    let glowCenter = CGPoint(x: 163, y: 492)
    context.drawRadialGradient(
        gradient([color(0x0077A1, opacity: 0.35), color(0x0077A1, opacity: 0)]),
        startCenter: glowCenter, startRadius: 0, endCenter: glowCenter, endRadius: 236,
        options: []
    )

    // Echo the rounded tile silhouette at the edge of the screen.
    for (size, offset, opacity): (CGFloat, CGFloat, CGFloat) in [
        (275, 0, 0.56), (251, 24, 0.32), (227, 48, 0.16)
    ] {
        let bounds = CGRect(x: -91 - offset, y: 717 + offset, width: size, height: size)
        let corner = size * 0.2
        context.addPath(CGPath(roundedRect: bounds, cornerWidth: corner, cornerHeight: corner, transform: nil))
        context.setStrokeColor(color(0x4DE3F0, opacity: opacity))
        context.setLineWidth(1.25)
        context.strokePath()
    }

    // The fold uses the diagonal from the cap on the original logo.
    func fold(offset: CGFloat) -> CGPath {
        let vertex = CGPoint(x: 108, y: 246 - offset)
        let slope: CGFloat = 72.0 / 132.0
        let path = CGMutablePath()
        path.addLines(between: [
            CGPoint(x: 0, y: 0),
            CGPoint(x: 0, y: vertex.y + vertex.x * slope),
            vertex,
            CGPoint(x: canvas.width, y: vertex.y + (canvas.width - vertex.x) * slope),
            CGPoint(x: canvas.width, y: 0)
        ])
        path.closeSubpath()
        return path
    }

    context.saveGState()
    context.addPath(fold(offset: 0))
    context.clip()
    context.drawLinearGradient(
        gradient([color(0x087EA8), color(0x43DEEF), color(0x91F5F4)], locations: [0, 0.45, 1]),
        start: CGPoint(x: 0, y: 280), end: CGPoint(x: canvas.width, y: 380),
        options: [.drawsBeforeStartLocation, .drawsAfterEndLocation]
    )
    context.restoreGState()

    context.saveGState()
    context.addPath(fold(offset: 12))
    context.clip()
    context.drawLinearGradient(
        gradient([color(0xF8FDFE), color(0xDDF4FA)]),
        start: CGPoint(x: 90, y: 320), end: CGPoint(x: 275, y: 0),
        options: [.drawsBeforeStartLocation, .drawsAfterEndLocation]
    )

    // These points follow the two white polygons in the 512 px source logo.
    let cap = CGMutablePath()
    for polygon: [(CGFloat, CGFloat)] in [
        [(124, 220), (256, 148), (388, 220), (388, 316), (364, 316), (364, 233), (256, 292)],
        [(172, 270), (256, 316), (340, 270), (340, 318), (256, 364), (172, 318)]
    ] {
        cap.addLines(between: polygon.map { x, y in
            CGPoint(x: 232 + (x - 256) * 1.36, y: 222 - (y - 148) * 1.36)
        })
        cap.closeSubpath()
    }
    context.addPath(cap)
    context.clip()
    context.drawLinearGradient(
        gradient([color(0x66B9D0), color(0xB9E5EE)]),
        start: CGPoint(x: 338, y: 220), end: CGPoint(x: 102, y: 16),
        options: [.drawsBeforeStartLocation, .drawsAfterEndLocation]
    )
    context.restoreGState()
}

func drawLockup(_ context: CGContext, center: CGPoint) {
    let logoFrame = CGRect(x: center.x - 57, y: center.y - 26, width: 114, height: 114)
    // The original file has a 16 px transparent gutter around its blue tile.
    let gutter = logoFrame.width * 16 / 512
    let tile = logoFrame.insetBy(dx: gutter, dy: gutter)
    let corner = tile.width * 0.2
    let rim = tile.insetBy(dx: -3, dy: -3)
    let rimPath = CGPath(roundedRect: rim, cornerWidth: corner + 3, cornerHeight: corner + 3, transform: nil)

    // A rotated copy of the rounded tile gives the original mark a colored edge.
    context.saveGState()
    context.translateBy(x: tile.midX + 9, y: tile.midY - 3)
    context.rotate(by: -.pi / 15)
    let backTile = CGRect(x: -tile.width / 2, y: -tile.height / 2, width: tile.width, height: tile.height)
    context.addPath(CGPath(roundedRect: backTile, cornerWidth: corner, cornerHeight: corner, transform: nil))
    context.clip()
    context.drawLinearGradient(
        gradient([color(0x91F5F4), color(0x19C8E4), color(0x0385AE)]),
        start: CGPoint(x: backTile.maxX, y: backTile.maxY),
        end: CGPoint(x: backTile.minX, y: backTile.minY),
        options: [.drawsBeforeStartLocation, .drawsAfterEndLocation]
    )
    context.restoreGState()

    context.saveGState()
    context.setShadow(offset: CGSize(width: -2, height: -5), blur: 9, color: color(0x001622, opacity: 0.64))
    context.setFillColor(color(0xF5FDFF))
    context.addPath(rimPath)
    context.fillPath()
    context.restoreGState()
    context.draw(logo, in: logoFrame)

    let wordmark = NSMutableAttributedString(
        string: "ExamHub",
        attributes: [
            .font: NSFont.systemFont(ofSize: 35, weight: .bold),
            .foregroundColor: NSColor.white,
            .kern: -1.0
        ]
    )
    wordmark.addAttribute(
        .foregroundColor, value: NSColor(cgColor: color(0x7CEBF4))!,
        range: NSRange(location: 4, length: 3)
    )
    let title = CTLineCreateWithAttributedString(wordmark)
    let titleWidth = CTLineGetTypographicBounds(title, nil, nil, nil)
    context.textMatrix = .identity
    context.textPosition = CGPoint(x: center.x - titleWidth / 2, y: center.y - 65)
    CTLineDraw(title, context)
}

let lockupCenter = CGPoint(x: lockupSide / 2, y: lockupSide / 2)
let width = Int(canvas.width)
let height = Int(canvas.height)
for scale in 1...3 {
    let suffix = scale == 1 ? "" : "@\(scale)x"
    saveImage(width: width, height: height, scale: scale, to: ios.appendingPathComponent(
        "LaunchBackdrop.imageset/LaunchBackdrop\(suffix).png"
    ), draw: drawBackdrop)
    saveImage(width: lockupSide, height: lockupSide, scale: scale, to: ios.appendingPathComponent(
        "LaunchImage.imageset/LaunchImage\(suffix).png"
    )) { drawLockup($0, center: lockupCenter) }
}

saveImage(width: width, height: height, scale: 3, to: android.appendingPathComponent(
    "drawable-nodpi/splash_backdrop.jpg"
), type: .jpeg, draw: drawBackdrop)
saveImage(width: lockupSide, height: lockupSide, scale: 4, to: android.appendingPathComponent(
    "drawable-xxxhdpi/splash_lockup.png"
)) { drawLockup($0, center: lockupCenter) }
saveImage(width: systemIconSide, height: systemIconSide, scale: 4, to: android.appendingPathComponent(
    "drawable-xxxhdpi/splash_icon.png"
)) { context in
    let center = CGFloat(systemIconSide) / 2
    let mask = CGRect(x: -96, y: -96, width: 192, height: 192)
    context.translateBy(x: center, y: center)
    context.addEllipse(in: mask)
    context.clip()
    // Keep the logo and wordmark inside the system's 192 dp circular mask.
    let safeScale: CGFloat = 0.9
    context.scaleBy(x: safeScale, y: safeScale)
    drawLockup(context, center: .zero)
}

if let previewPath = CommandLine.arguments.dropFirst().first {
    saveImage(width: width, height: height, scale: 2, to: URL(fileURLWithPath: previewPath)) { context in
        drawBackdrop(context)
        drawLockup(context, center: CGPoint(x: canvas.width / 2, y: canvas.height / 2))
    }
}
