public struct MoonStateLayer: Sendable, Equatable {
    public let hovered: Double
    public let focused: Double
    public let pressed: Double
    public let dragged: Double
    public let disabledContainer: Double
    public let disabledContent: Double
    public let disabled: Double
    public let focusRing: Double
    public let scrim: Double

    public init(
        hovered: Double,
        focused: Double,
        pressed: Double,
        dragged: Double,
        disabledContainer: Double,
        disabledContent: Double,
        disabled: Double,
        focusRing: Double,
        scrim: Double
    ) {
        self.hovered = hovered
        self.focused = focused
        self.pressed = pressed
        self.dragged = dragged
        self.disabledContainer = disabledContainer
        self.disabledContent = disabledContent
        self.disabled = disabled
        self.focusRing = focusRing
        self.scrim = scrim
    }
}

public extension MoonStateLayer {
    static let standard = MoonStateLayer(
        hovered: 0.08,
        focused: 0.10,
        pressed: 0.10,
        dragged: 0.16,
        disabledContainer: 0.12,
        disabledContent: 0.38,
        disabled: 0.5,
        focusRing: 0.5,
        scrim: 0.5
    )
}
