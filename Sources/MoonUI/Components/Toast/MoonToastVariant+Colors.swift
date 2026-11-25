import SwiftUI

extension MoonToastVariant {
    var defaultSystemImage: String? {
        switch self {
        case .standard: nil
        case .success: "checkmark.circle.fill"
        case .warning: "exclamationmark.triangle.fill"
        case .error: "xmark.octagon.fill"
        }
    }

    var symbolColor: KeyPath<MoonColors, Color> {
        switch self {
        case .standard: \.tint
        case .success: \.success
        case .warning: \.warning
        case .error: \.destructive
        }
    }
}
