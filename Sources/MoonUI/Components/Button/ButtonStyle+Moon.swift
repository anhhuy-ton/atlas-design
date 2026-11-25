import SwiftUI

public extension ButtonStyle where Self == MoonButtonStyle {
    static func moon(_ variant: MoonButtonVariant = .prominent, isFullWidth: Bool = false) -> MoonButtonStyle {
        MoonButtonStyle(variant: variant, isFullWidth: isFullWidth)
    }
}
