import SwiftUI

public struct MoonElevation: Sendable, Equatable {
    public let none: MoonShadow
    public let floating: MoonShadow

    public init(none: MoonShadow, floating: MoonShadow) {
        self.none = none
        self.floating = floating
    }
}

public extension MoonElevation {
    static let standard = MoonElevation(
        none: MoonShadow(color: .black, radius: 0, y: 0, lightOpacity: 0, darkOpacity: 0),
        floating: MoonShadow(color: .black, radius: 16, y: 4, lightOpacity: 0.12, darkOpacity: 0.32)
    )
}
