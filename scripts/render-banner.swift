import AppKit
import ImageIO
import UniformTypeIdentifiers

// Compose the original portfolio GIF and SVGs into a GitHub-compatible banner.
// No character regeneration: every source GIF frame keeps its original timing.
let root = URL(fileURLWithPath: CommandLine.arguments.count > 1 ? CommandLine.arguments[1] : FileManager.default.currentDirectoryPath)
let assets = root.appendingPathComponent("assets")
let source = CGImageSourceCreateWithURL(assets.appendingPathComponent("site-astronaut.gif") as CFURL, nil)!
let count = CGImageSourceGetCount(source)
let clouds = [3,4].map { NSImage(contentsOf: assets.appendingPathComponent("site-cloud-\($0).svg"))! }
func color(_ hex: UInt32, _ alpha: CGFloat = 1) -> NSColor {
    NSColor(srgbRed: CGFloat((hex >> 16)&255)/255, green: CGFloat((hex >> 8)&255)/255, blue: CGFloat(hex&255)/255, alpha: alpha)
}
final class Banner: NSView {
    var index = 0
    override var isFlipped: Bool { true }
    init() { super.init(frame: NSRect(x:0,y:0,width:1200,height:440)) }
    required init?(coder: NSCoder) { fatalError() }
    func text(_ s: String, _ x: CGFloat, _ y: CGFloat, _ size: CGFloat, _ ink: NSColor, mono: Bool = false, bold: Bool = false) {
        let font = mono ? NSFont.monospacedSystemFont(ofSize:size,weight:.regular) : NSFont.systemFont(ofSize:size,weight:bold ? .bold : .regular)
        (s as NSString).draw(at:NSPoint(x:x,y:y),withAttributes:[.font:font,.foregroundColor:ink])
    }
    override func draw(_ dirty: NSRect) {
        color(0x12151b).setFill(); bounds.fill()
        let t = Double(index) / Double(count) * Double.pi * 2
        // Original cloud shapes from the site; slow, seamless drift and pulse.
        let placements: [(CGFloat,CGFloat,CGFloat)] = [(30,75,170),(540,64,190),(765,95,210),(1030,280,210),(580,290,250),(70,320,190)]
        for (n,p) in placements.enumerated() {
            let cloud=clouds[n%2]
            let width=p.2
            let height=width*cloud.size.height/cloud.size.width
            let phase=t+Double(n)*1.3
            cloud.draw(in:NSRect(x:p.0+CGFloat(sin(phase))*14,y:p.1+CGFloat(cos(phase))*5,width:width,height:height),from:.zero,operation:.sourceOver,fraction:0.055+0.018*CGFloat(sin(phase)),respectFlipped:true,hints:nil)
        }
        color(0x30343e).setStroke()
        NSBezierPath(roundedRect:bounds.insetBy(dx:1,dy:1),xRadius:24,yRadius:24).stroke()
        for (n,hex) in [UInt32(0xff7548),0xf8d47b,0x9ae5da].enumerated() {
            color(hex).setFill(); NSBezierPath(ovalIn:NSRect(x:32+n*20,y:25,width:8,height:8)).fill()
        }
        let line=NSBezierPath(); line.move(to:NSPoint(x:32,y:52)); line.line(to:NSPoint(x:1168,y:52)); line.move(to:NSPoint(x:32,y:397)); line.line(to:NSPoint(x:1168,y:397)); line.stroke()
        text("MOHA / THE CREATIVE PLAYGROUND",110,20,14,color(0xa3abb9),mono:true)
        text("NAIROBI, KENYA",948,20,14,color(0xa3abb9),mono:true)
        text("KARIBU. I’M MOHA.",43,85,17,color(0xff7548),mono:true)
        text("Serious craft.",40,119,70,color(0xfff3dc),bold:true)
        text("A playful mind.",40,197,70,color(0xff7548),bold:true)
        text("Frontend · Mobile · Creative development",44,296,22,color(0xfff3dc))
        text("Building useful things with a little more personality.",44,338,14,color(0xa3abb9),mono:true)
        guard let frame=CGImageSourceCreateImageAtIndex(source,index,nil) else { fatalError("Cannot decode frame") }
        let astronaut=NSImage(cgImage:frame,size:NSSize(width:frame.width,height:frame.height))
        astronaut.draw(in:NSRect(x:800,y:65,width:325,height:325),from:.zero,operation:.sourceOver,fraction:1,respectFlipped:true,hints:[.interpolation:NSImageInterpolation.high])
        text("IDEA → INTERFACE → SOMETHING PEOPLE CAN USE",43,412,14,color(0xa3abb9),mono:true)
        text("LET’S BUILD ↗",973,412,14,color(0xff7548),mono:true)
    }
    func capture() -> CGImage {
        let rep=bitmapImageRepForCachingDisplay(in:bounds)!
        cacheDisplay(in:bounds,to:rep)
        return rep.cgImage!
    }
}
_ = NSApplication.shared
let banner=Banner()
let gif=assets.appendingPathComponent("profile-banner.gif")
let poster=assets.appendingPathComponent("profile-banner.png")
guard let dest=CGImageDestinationCreateWithURL(gif as CFURL,UTType.gif.identifier as CFString,count,nil) else { fatalError("Cannot export GIF") }
CGImageDestinationSetProperties(dest,[kCGImagePropertyGIFDictionary:[kCGImagePropertyGIFLoopCount:0]] as CFDictionary)
for i in 0..<count {
    autoreleasepool {
        banner.index=i; banner.needsDisplay=true
        let frame=banner.capture()
        let props=CGImageSourceCopyPropertiesAtIndex(source,i,nil) as? [CFString:Any]
        let gifProps=props?[kCGImagePropertyGIFDictionary] as? [CFString:Any]
        let delay=(gifProps?[kCGImagePropertyGIFUnclampedDelayTime] as? Double) ?? (gifProps?[kCGImagePropertyGIFDelayTime] as? Double) ?? 0.04
        CGImageDestinationAddImage(dest,frame,[kCGImagePropertyGIFDictionary:[kCGImagePropertyGIFDelayTime:delay,kCGImagePropertyGIFUnclampedDelayTime:delay]] as CFDictionary)
        if i==5, let png=CGImageDestinationCreateWithURL(poster as CFURL,UTType.png.identifier as CFString,1,nil) {
            CGImageDestinationAddImage(png,frame,nil); CGImageDestinationFinalize(png)
        }
    }
}
guard CGImageDestinationFinalize(dest) else { fatalError("GIF export failed") }
print("Rendered \(count) frames to \(gif.path)")
