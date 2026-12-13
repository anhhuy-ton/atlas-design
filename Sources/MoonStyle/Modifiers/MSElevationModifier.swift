import SwiftUI

struct MSElevationModifier: ViewModifier {
    @Environment(\.msTheme) private var theme
    @Environment(\.colorScheme) private var appearance
    let level: KeyPath<MSElevation, MSShadow>

    func body(content: Content) -> some View {
        let shadow = theme.elevation[keyPath: level]
        content.shadow(
            color: shadow.color.opacity(shadow.opacity(for: appearance)),
            radius: shadow.radius,
            y: shadow.y
        )
    }
}
