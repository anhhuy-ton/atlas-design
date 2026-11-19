import SwiftUI

extension MoonCardVariant {
    func containerColor(in colors: MoonColorScheme) -> Color {
        switch self {
        case .elevated, .outlined: colors.surface
        case .filled: colors.surfaceContainerHighest
        }
    }

    func borderColor(in colors: MoonColorScheme) -> Color {
        switch self {
        case .elevated, .outlined: colors.outlineVariant
        case .filled: .clear
        }
    }

    var elevation: KeyPath<MoonElevation, MoonShadow> {
        switch self {
        case .elevated: \.level2
        case .filled, .outlined: \.level0
        }
    }
}
