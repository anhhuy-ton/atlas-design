import CoreGraphics

public struct MoonInteraction: Sendable, Equatable {
    public let pressedOpacity: Double
    public let pressedScale: CGFloat

    public init(pressedOpacity: Double, pressedScale: CGFloat) {
        self.pressedOpacity = pressedOpacity
        self.pressedScale = pressedScale
    }
}

public extension MoonInteraction {
    static let standard = MoonInteraction(pressedOpacity: 0.7, pressedScale: 0.97)
}
