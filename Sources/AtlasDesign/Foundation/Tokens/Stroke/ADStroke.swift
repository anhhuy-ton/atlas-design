import CoreGraphics

public struct ADStroke: Sendable, Equatable {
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

public extension ADStroke {
    static let standard = ADStroke(thin: 1, thick: 2)
}
