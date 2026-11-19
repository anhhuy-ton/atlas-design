import SwiftUI

public extension View {
    func moonTextStyle(_ style: KeyPath<MoonTypography, MoonTextStyle>) -> some View {
        modifier(MoonTextStyleModifier(style: style))
    }
}
