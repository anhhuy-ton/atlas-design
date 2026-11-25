import SwiftUI

extension MoonCardVariant {
    func containerColor(in colors: MoonColors) -> Color {
        switch self {
        case .elevated, .outlined: colors.groupedBackground
        case .filled: colors.tertiaryFill
        }
    }

    func borderColor(in colors: MoonColors) -> Color {
        switch self {
        case .elevated, .outlined: colors.separator
        case .filled: .clear
        }
    }

    var elevation: KeyPath<MoonElevation, MoonShadow> {
        switch self {
        case .elevated: \.none
        case .filled, .outlined: \.none
        }
    }
}
