import SwiftUI

extension MoonBadgeTone {
    func foregroundColor(in colors: MoonColors) -> Color {
        switch self {
        case .neutral: colors.secondaryLabel
        case .tint: colors.tint
        case .success: colors.success
        case .warning: colors.warning
        case .destructive: colors.destructive
        case .info: colors.info
        }
    }

    func backgroundColor(in colors: MoonColors) -> Color {
        switch self {
        case .neutral: colors.secondaryFill
        case .tint: colors.tintFill
        case .success: colors.successFill
        case .warning: colors.warningFill
        case .destructive: colors.destructiveFill
        case .info: colors.infoFill
        }
    }
}
