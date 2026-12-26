import SwiftUI

extension ADTextFieldVariant {
    func containerColor(in colors: ADColors, isEnabled: Bool) -> Color {
        switch self {
        case .filled: isEnabled ? colors.tertiaryFill : colors.quaternaryFill
        case .plain: .clear
        }
    }

    func borderColor(in colors: ADColors, isFocused: Bool, isError: Bool) -> Color {
        guard self == .filled else { return .clear }
        if isError { return colors.destructive }
        return isFocused ? colors.tint : .clear
    }

    var showsLabel: Bool {
        self == .filled
    }
}
