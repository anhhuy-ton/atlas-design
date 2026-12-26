import SwiftUI

struct ADElevationModifier: ViewModifier {
    @Environment(\.adTheme) private var theme
    @Environment(\.colorScheme) private var appearance
    let level: KeyPath<ADElevation, ADShadow>

    func body(content: Content) -> some View {
        let shadow = theme.elevation[keyPath: level]
        content.shadow(
            color: shadow.color.opacity(shadow.opacity(for: appearance)),
            radius: shadow.radius,
            y: shadow.y
        )
    }
}
