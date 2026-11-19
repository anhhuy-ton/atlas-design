import SwiftUI

struct MoonTextStyleModifier: ViewModifier {
    @Environment(\.moonTheme) private var theme
    let style: KeyPath<MoonTypography, MoonTextStyle>

    func body(content: Content) -> some View {
        content.modifier(MoonScaledTextModifier(style: theme.typography[keyPath: style]))
    }
}
