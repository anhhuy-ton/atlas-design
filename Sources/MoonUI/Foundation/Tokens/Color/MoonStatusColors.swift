import SwiftUI
import UIKit

public struct MoonStatusColors: Sendable, Equatable {
    public let success: Color
    public let warning: Color
    public let destructive: Color
    public let info: Color

    public init(success: Color, warning: Color, destructive: Color, info: Color) {
        self.success = success
        self.warning = warning
        self.destructive = destructive
        self.info = info
    }
}

public extension MoonStatusColors {
    static let system = MoonStatusColors(
        success: Color(uiColor: .systemGreen),
        warning: Color(uiColor: .systemOrange),
        destructive: Color(uiColor: .systemRed),
        info: Color(uiColor: .systemBlue)
    )
}
