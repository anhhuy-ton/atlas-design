import SwiftUI

public struct ADElevation: Sendable, Equatable {
    public let none: ADShadow
    public let floating: ADShadow

    public init(none: ADShadow, floating: ADShadow) {
        self.none = none
        self.floating = floating
    }
}

public extension ADElevation {
    static let standard = ADElevation(
        none: ADShadow(color: .black, radius: 0, y: 0, lightOpacity: 0, darkOpacity: 0),
        floating: ADShadow(color: .black, radius: 16, y: 4, lightOpacity: 0.12, darkOpacity: 0.32)
    )
}
