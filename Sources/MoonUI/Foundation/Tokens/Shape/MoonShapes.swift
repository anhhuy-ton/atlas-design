import CoreGraphics

public struct MoonShapes: Sendable, Equatable {
    public let none: CGFloat
    public let extraSmall: CGFloat
    public let small: CGFloat
    public let medium: CGFloat
    public let large: CGFloat
    public let extraLarge: CGFloat

    public init(
        none: CGFloat,
        extraSmall: CGFloat,
        small: CGFloat,
        medium: CGFloat,
        large: CGFloat,
        extraLarge: CGFloat
    ) {
        self.none = none
        self.extraSmall = extraSmall
        self.small = small
        self.medium = medium
        self.large = large
        self.extraLarge = extraLarge
    }
}

public extension MoonShapes {
    static let standard = MoonShapes(
        none: 0,
        extraSmall: 4,
        small: 8,
        medium: 12,
        large: 16,
        extraLarge: 28
    )
}
