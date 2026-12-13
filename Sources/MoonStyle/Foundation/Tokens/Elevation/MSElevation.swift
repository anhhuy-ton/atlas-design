import SwiftUI

public struct MSElevation: Sendable, Equatable {
    public let none: MSShadow
    public let floating: MSShadow

    public init(none: MSShadow, floating: MSShadow) {
        self.none = none
        self.floating = floating
    }
}

public extension MSElevation {
    static let standard = MSElevation(
        none: MSShadow(color: .black, radius: 0, y: 0, lightOpacity: 0, darkOpacity: 0),
        floating: MSShadow(color: .black, radius: 16, y: 4, lightOpacity: 0.12, darkOpacity: 0.32)
    )
}
