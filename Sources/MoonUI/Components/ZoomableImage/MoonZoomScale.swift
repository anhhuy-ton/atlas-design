import CoreGraphics

enum MoonZoomScale {
    static let minimum: CGFloat = 1
    static let maximum: CGFloat = 5
    static let doubleTap: CGFloat = 2.5
    static let overshoot: CGFloat = 0.8
    static let zoomedThreshold: CGFloat = 0.01

    static func clamped(_ scale: CGFloat) -> CGFloat {
        min(max(scale, minimum), maximum)
    }

    static func toggled(from scale: CGFloat) -> CGFloat {
        scale > minimum ? minimum : doubleTap
    }

    static func isZoomed(_ scale: CGFloat) -> Bool {
        scale > minimum + zoomedThreshold
    }

    static func clampedOffset(_ offset: CGSize, scale: CGFloat, in size: CGSize) -> CGSize {
        let maxX = size.width * (scale - 1) / 2
        let maxY = size.height * (scale - 1) / 2
        return CGSize(width: min(max(offset.width, -maxX), maxX), height: min(max(offset.height, -maxY), maxY))
    }
}
