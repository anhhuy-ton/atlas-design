import CoreGraphics

public struct MoonSpacing: Sendable, Equatable {
    public let extraSmall: CGFloat
    public let small: CGFloat
    public let medium: CGFloat
    public let large: CGFloat
    public let extraLarge: CGFloat

    public init(
        extraSmall: CGFloat,
        small: CGFloat,
        medium: CGFloat,
        large: CGFloat,
        extraLarge: CGFloat
    ) {
        self.extraSmall = extraSmall
        self.small = small
        self.medium = medium
        self.large = large
        self.extraLarge = extraLarge
    }
}

public extension MoonSpacing {
    static let standard = MoonSpacing(
        extraSmall: 4,
        small: 8,
        medium: 16,
        large: 24,
        extraLarge: 32
    )
}
