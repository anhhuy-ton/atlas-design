import SwiftUI

extension MSToastVariant {
    var defaultSystemImage: String? {
        switch self {
        case .standard: nil
        case .success: "checkmark.circle.fill"
        case .warning: "exclamationmark.triangle.fill"
        case .error: "xmark.octagon.fill"
        }
    }

    var symbolColor: KeyPath<MSColors, Color> {
        switch self {
        case .standard: \.tint
        case .success: \.success
        case .warning: \.warning
        case .error: \.destructive
        }
    }
}
