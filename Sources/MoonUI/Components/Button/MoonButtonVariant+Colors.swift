import SwiftUI

extension MoonButtonVariant {
    func containerColor(in colors: MoonColorScheme) -> Color {
        switch self {
        case .filled: colors.primary
        case .tonal: colors.secondaryContainer
        case .outlined: colors.surface
        case .elevated: colors.surfaceContainerLow
        case .text: .clear
        }
    }

    func contentColor(in colors: MoonColorScheme) -> Color {
        switch self {
        case .filled: colors.onPrimary
        case .tonal: colors.onSecondaryContainer
        case .outlined, .text, .elevated: colors.onSurface
        }
    }

    func borderColor(in colors: MoonColorScheme) -> Color {
        switch self {
        case .outlined: colors.outlineVariant
        case .filled, .tonal, .text, .elevated: .clear
        }
    }

    var elevation: KeyPath<MoonElevation, MoonShadow> {
        switch self {
        case .filled, .tonal, .outlined: \.level1
        case .elevated: \.level2
        case .text: \.level0
        }
    }
}
