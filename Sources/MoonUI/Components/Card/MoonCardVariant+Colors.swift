import SwiftUI

extension MoonCardVariant {
    func containerColor(in colors: MoonColorScheme) -> Color {
        switch self {
        case .elevated: colors.surfaceContainerLow
        case .filled: colors.surfaceContainerHighest
        case .outlined: colors.surface
        }
    }

    func borderColor(in colors: MoonColorScheme) -> Color {
        switch self {
        case .elevated, .filled: .clear
        case .outlined: colors.outlineVariant
        }
    }

    var elevation: KeyPath<MoonElevation, MoonShadow> {
        switch self {
        case .elevated: \.level1
        case .filled, .outlined: \.level0
        }
    }
}
