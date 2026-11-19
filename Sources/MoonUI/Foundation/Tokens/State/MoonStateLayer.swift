public struct MoonStateLayer: Sendable, Equatable {
    public let hovered: Double
    public let focused: Double
    public let pressed: Double
    public let dragged: Double
    public let disabledContainer: Double
    public let disabledContent: Double

    public init(
        hovered: Double,
        focused: Double,
        pressed: Double,
        dragged: Double,
        disabledContainer: Double,
        disabledContent: Double
    ) {
        self.hovered = hovered
        self.focused = focused
        self.pressed = pressed
        self.dragged = dragged
        self.disabledContainer = disabledContainer
        self.disabledContent = disabledContent
    }
}

public extension MoonStateLayer {
    static let standard = MoonStateLayer(
        hovered: 0.08,
        focused: 0.10,
        pressed: 0.10,
        dragged: 0.16,
        disabledContainer: 0.12,
        disabledContent: 0.38
    )
}
