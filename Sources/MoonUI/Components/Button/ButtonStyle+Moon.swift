import SwiftUI

public extension ButtonStyle where Self == MoonButtonStyle {
    static func moon(_ variant: MoonButtonVariant, size: MoonButtonSize = .medium) -> MoonButtonStyle {
        MoonButtonStyle(variant: variant, size: size)
    }
}
