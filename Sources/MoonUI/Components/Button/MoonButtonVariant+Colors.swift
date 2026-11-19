import SwiftUI

extension MoonButtonVariant {
    func containerColor(in colors: MoonColorScheme) -> Color {
        switch self {
        case .filled: colors.primary
        case .tonal: colors.secondaryContainer
        case .elevated: colors.surfaceContainerLow
        case .outlined, .text: .clear
        }
    }

    func contentColor(in colors: MoonColorScheme) -> Color {
        switch self {
        case .filled: colors.onPrimary
        case .tonal: colors.onSecondaryContainer
        case .outlined, .text, .elevated: colors.primary
        }
    }

    func borderColor(in colors: MoonColorScheme) -> Color {
        switch self {
        case .outlined: colors.outline
        case .filled, .tonal, .text, .elevated: .clear
        }
    }

    var hasContainer: Bool {
        switch self {
        case .filled, .tonal, .elevated: true
        case .outlined, .text: false
        }
    }

    var hasBorder: Bool {
        self == .outlined
    }

    var elevation: KeyPath<MoonElevation, MoonShadow> {
        switch self {
        case .elevated: \.level1
        case .filled, .tonal, .outlined, .text: \.level0
        }
    }
}
