import CoreGraphics

public struct MoonStroke: Sendable, Equatable {
    public let thin: CGFloat
    public let thick: CGFloat

    public init(thin: CGFloat, thick: CGFloat) {
        self.thin = thin
        self.thick = thick
    }

    public func hairline(displayScale: CGFloat) -> CGFloat {
        thin / displayScale
    }
}

public extension MoonStroke {
    static let standard = MoonStroke(thin: 1, thick: 2)
}
