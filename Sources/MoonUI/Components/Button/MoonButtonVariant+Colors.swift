import SwiftUI

extension MoonButtonVariant {
    func containerColor(in colors: MoonColors, role: ButtonRole?, isEnabled: Bool) -> Color {
        switch self {
        case .prominent: isEnabled ? accentColor(in: colors, role: role) : colors.quaternaryFill
        case .bordered: isEnabled ? accentFill(in: colors, role: role) : colors.quaternaryFill
        case .plain: .clear
        }
    }

    func contentColor(in colors: MoonColors, role: ButtonRole?, isEnabled: Bool) -> Color {
        guard isEnabled else { return colors.tertiaryLabel }
        switch self {
        case .prominent: return role == .destructive ? colors.onStatus : colors.onTint
        case .bordered, .plain: return accentColor(in: colors, role: role)
        }
    }

    private func accentColor(in colors: MoonColors, role: ButtonRole?) -> Color {
        role == .destructive ? colors.destructive : colors.tint
    }

    private func accentFill(in colors: MoonColors, role: ButtonRole?) -> Color {
        role == .destructive ? colors.destructiveFill : colors.tintFill
    }
}
