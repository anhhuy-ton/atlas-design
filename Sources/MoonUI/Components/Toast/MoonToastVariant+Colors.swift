import SwiftUI

extension MoonToastVariant {
    func containerColor(in colors: MoonColorScheme) -> Color {
        switch self {
        case .standard: colors.surface
        case .error: colors.errorContainer
        }
    }

    func contentColor(in colors: MoonColorScheme) -> Color {
        switch self {
        case .standard: colors.onSurface
        case .error: colors.onErrorContainer
        }
    }

    func supportingColor(in colors: MoonColorScheme) -> Color {
        switch self {
        case .standard: colors.onSurfaceVariant
        case .error: colors.onErrorContainer
        }
    }

    func borderColor(in colors: MoonColorScheme) -> Color {
        switch self {
        case .standard: colors.outlineVariant
        case .error: colors.error
        }
    }
}
