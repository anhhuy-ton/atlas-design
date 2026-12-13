import SwiftUI

struct MSToastView: View {
    private static let maxWidth: CGFloat = 420

    @Environment(\.msTheme) private var theme
    let toast: MSToast
    let onAction: () -> Void

    var body: some View {
        HStack(spacing: theme.spacing.small) {
            if let systemImage = toast.systemImage {
                MSIcon(systemName: systemImage, textStyle: .body, color: toast.variant.symbolColor)
            }
            VStack(alignment: .leading, spacing: theme.spacing.extraSmall) {
                MSText(verbatim: String(localized: toast.title), style: .subheadline, weight: .semibold)
                if let message = toast.message {
                    MSText(verbatim: String(localized: message), style: .subheadline, color: \.secondaryLabel)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            if let action = toast.action {
                MSButton(action.title, variant: .bordered, role: action.role, action: onAction)
                    .controlSize(.small)
            }
        }
        .padding(.horizontal, theme.spacing.medium)
        .padding(.vertical, theme.spacing.small + theme.spacing.extraSmall)
        .frame(maxWidth: Self.maxWidth)
        .background(
            RoundedRectangle(cornerRadius: theme.shapes.large, style: .continuous)
                .fill(.regularMaterial)
                .msElevation(\.floating)
        )
        .accessibilityElement(children: .contain)
    }
}
