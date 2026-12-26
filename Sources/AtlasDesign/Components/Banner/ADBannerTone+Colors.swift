import SwiftUI

extension ADBannerTone {
    var defaultSystemImage: String {
        switch self {
        case .tint: "sparkles"
        case .success: "checkmark.circle.fill"
        case .warning: "exclamationmark.triangle.fill"
        case .destructive: "xmark.octagon.fill"
        case .info: "info.circle.fill"
        }
    }

    var symbolColor: KeyPath<ADColors, Color> {
        switch self {
        case .tint: \.tint
        case .success: \.success
        case .warning: \.warning
        case .destructive: \.destructive
        case .info: \.info
        }
    }

    func backgroundColor(in colors: ADColors) -> Color {
        switch self {
        case .tint: colors.tintFill
        case .success: colors.successFill
        case .warning: colors.warningFill
        case .destructive: colors.destructiveFill
        case .info: colors.infoFill
        }
    }
}
