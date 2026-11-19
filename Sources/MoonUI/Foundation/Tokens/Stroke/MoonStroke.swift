import CoreGraphics

public struct MoonStroke: Sendable, Equatable {
    public let thin: CGFloat
    public let thick: CGFloat
    public let ring: CGFloat

    public init(thin: CGFloat, thick: CGFloat, ring: CGFloat) {
        self.thin = thin
        self.thick = thick
        self.ring = ring
    }
}

public extension MoonStroke {
    static let standard = MoonStroke(thin: 1, thick: 2, ring: 3)
}
