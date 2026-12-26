import SwiftUI

extension ADButtonVariant {
    func containerColor(in colors: ADColors, role: ButtonRole?, isEnabled: Bool) -> Color {
        switch self {
        case .prominent: isEnabled ? accentColor(in: colors, role: role) : colors.quaternaryFill
        case .bordered: isEnabled ? accentFill(in: colors, role: role) : colors.quaternaryFill
        case .plain: .clear
        }
    }

    func contentColor(in colors: ADColors, role: ButtonRole?, isEnabled: Bool) -> Color {
        guard isEnabled else { return colors.tertiaryLabel }
        switch self {
        case .prominent: return role == .destructive ? colors.onStatus : colors.onTint
        case .bordered, .plain: return accentColor(in: colors, role: role)
        }
    }

    private func accentColor(in colors: ADColors, role: ButtonRole?) -> Color {
        role == .destructive ? colors.destructive : colors.tint
    }

    private func accentFill(in colors: ADColors, role: ButtonRole?) -> Color {
        role == .destructive ? colors.destructiveFill : colors.tintFill
    }
}
