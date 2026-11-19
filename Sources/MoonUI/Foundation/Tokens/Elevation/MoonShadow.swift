import CoreGraphics

public struct MoonShadow: Sendable, Equatable {
    public let radius: CGFloat
    public let y: CGFloat
    public let opacity: Double

    public init(radius: CGFloat, y: CGFloat, opacity: Double) {
        self.radius = radius
        self.y = y
        self.opacity = opacity
    }
}
