import CoreGraphics

public struct ADInteraction: Sendable, Equatable {
    public let pressedOpacity: Double
    public let pressedScale: CGFloat

    public init(pressedOpacity: Double, pressedScale: CGFloat) {
        self.pressedOpacity = pressedOpacity
        self.pressedScale = pressedScale
    }
}

public extension ADInteraction {
    static let standard = ADInteraction(pressedOpacity: 0.7, pressedScale: 0.97)
}
