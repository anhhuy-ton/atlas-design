import SwiftUI

public extension ButtonStyle where Self == MoonButtonStyle {
    static func moon(_ variant: MoonButtonVariant) -> MoonButtonStyle {
        MoonButtonStyle(variant: variant)
    }
}
