import SwiftUI

extension MoonToastVariant {
    func containerColor(in colors: MoonColors) -> Color {
        switch self {
        case .standard: colors.groupedBackground
        case .error: colors.destructiveFill
        }
    }

    func contentColor(in colors: MoonColors) -> Color {
        switch self {
        case .standard: colors.label
        case .error: colors.destructive
        }
    }

    func supportingColor(in colors: MoonColors) -> Color {
        switch self {
        case .standard: colors.secondaryLabel
        case .error: colors.destructive
        }
    }

    func borderColor(in colors: MoonColors) -> Color {
        switch self {
        case .standard: colors.separator
        case .error: colors.destructive
        }
    }
}
