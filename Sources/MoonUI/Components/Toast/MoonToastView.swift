import SwiftUI

struct MoonToastView: View {
    private static let maxWidth: CGFloat = 420

    @Environment(\.moonTheme) private var theme
    let toast: MoonToast
    let onAction: () -> Void

    var body: some View {
        HStack(spacing: theme.spacing.small) {
            if let systemImage = toast.systemImage {
                MoonIcon(systemName: systemImage, textStyle: .body, color: toast.variant.symbolColor)
            }
            VStack(alignment: .leading, spacing: theme.spacing.extraSmall) {
                MoonText(verbatim: String(localized: toast.title), style: .subheadline, weight: .semibold)
                if let message = toast.message {
                    MoonText(verbatim: String(localized: message), style: .subheadline, color: \.secondaryLabel)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            if let action = toast.action {
                MoonButton(action.title, variant: .bordered, role: action.role, action: onAction)
                    .controlSize(.small)
            }
        }
        .padding(.horizontal, theme.spacing.medium)
        .padding(.vertical, theme.spacing.small + theme.spacing.extraSmall)
        .frame(maxWidth: Self.maxWidth)
        .background(
            RoundedRectangle(cornerRadius: theme.shapes.large, style: .continuous)
                .fill(.regularMaterial)
                .moonElevation(\.floating)
        )
        .accessibilityElement(children: .contain)
    }
}
