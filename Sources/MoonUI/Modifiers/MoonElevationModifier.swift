import SwiftUI

struct MoonElevationModifier: ViewModifier {
    @Environment(\.moonTheme) private var theme
    @Environment(\.moonColorScheme) private var colorScheme
    let level: KeyPath<MoonElevation, MoonShadow>

    func body(content: Content) -> some View {
        let shadow = theme.elevation[keyPath: level]
        content.shadow(
            color: colorScheme.shadow.opacity(shadow.opacity),
            radius: shadow.radius,
            y: shadow.y
        )
    }
}
