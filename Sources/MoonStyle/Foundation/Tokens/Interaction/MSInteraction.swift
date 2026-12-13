import CoreGraphics

public struct MSInteraction: Sendable, Equatable {
    public let pressedOpacity: Double
    public let pressedScale: CGFloat

    public init(pressedOpacity: Double, pressedScale: CGFloat) {
        self.pressedOpacity = pressedOpacity
        self.pressedScale = pressedScale
    }
}

public extension MSInteraction {
    static let standard = MSInteraction(pressedOpacity: 0.7, pressedScale: 0.97)
}
