public struct MoonElevation: Sendable, Equatable {
    public let level0: MoonShadow
    public let level1: MoonShadow
    public let level2: MoonShadow
    public let level3: MoonShadow
    public let level4: MoonShadow
    public let level5: MoonShadow

    public init(
        level0: MoonShadow,
        level1: MoonShadow,
        level2: MoonShadow,
        level3: MoonShadow,
        level4: MoonShadow,
        level5: MoonShadow
    ) {
        self.level0 = level0
        self.level1 = level1
        self.level2 = level2
        self.level3 = level3
        self.level4 = level4
        self.level5 = level5
    }
}

public extension MoonElevation {
    static let standard = MoonElevation(
        level0: MoonShadow(radius: 0, y: 0, opacity: 0),
        level1: MoonShadow(radius: 1, y: 1, opacity: 0.2),
        level2: MoonShadow(radius: 3, y: 1, opacity: 0.2),
        level3: MoonShadow(radius: 6, y: 2, opacity: 0.2),
        level4: MoonShadow(radius: 8, y: 4, opacity: 0.2),
        level5: MoonShadow(radius: 12, y: 6, opacity: 0.2)
    )
}
