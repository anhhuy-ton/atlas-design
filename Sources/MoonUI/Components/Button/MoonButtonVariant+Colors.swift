import SwiftUI

extension MoonButtonVariant {
    func containerColor(in colors: MoonColors) -> Color {
        switch self {
        case .filled: colors.tint
        case .tonal: colors.tintFill
        case .outlined: colors.groupedBackground
        case .elevated: colors.secondaryBackground
        case .text: .clear
        }
    }

    func contentColor(in colors: MoonColors) -> Color {
        switch self {
        case .filled: colors.onTint
        case .tonal: colors.tint
        case .outlined, .text, .elevated: colors.label
        }
    }

    func borderColor(in colors: MoonColors) -> Color {
        switch self {
        case .outlined: colors.separator
        case .filled, .tonal, .text, .elevated: .clear
        }
    }

    var elevation: KeyPath<MoonElevation, MoonShadow> {
        switch self {
        case .filled, .tonal, .outlined: \.none
        case .elevated: \.none
        case .text: \.none
        }
    }
}
