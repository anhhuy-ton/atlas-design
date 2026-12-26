import CoreGraphics

public struct ADShapes: Sendable, Equatable {
    public let none: CGFloat
    public let small: CGFloat
    public let medium: CGFloat
    public let large: CGFloat
    public let extraLarge: CGFloat

    public init(none: CGFloat, small: CGFloat, medium: CGFloat, large: CGFloat, extraLarge: CGFloat) {
        self.none = none
        self.small = small
        self.medium = medium
        self.large = large
        self.extraLarge = extraLarge
    }
}

public extension ADShapes {
    static let standard = ADShapes(none: 0, small: 6, medium: 10, large: 14, extraLarge: 22)
}
