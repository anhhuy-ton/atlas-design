import SwiftUI

extension MoonTextFieldVariant {
    func containerColor(in colors: MoonColors, isEnabled: Bool) -> Color {
        switch self {
        case .filled: isEnabled ? colors.tertiaryFill : colors.quaternaryFill
        case .plain: .clear
        }
    }

    func borderColor(in colors: MoonColors, isFocused: Bool, isError: Bool) -> Color {
        guard self == .filled else { return .clear }
        if isError { return colors.destructive }
        return isFocused ? colors.tint : .clear
    }

    var showsLabel: Bool {
        self == .filled
    }
}
