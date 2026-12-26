import SwiftUI

struct ADToastView: View {
    private static let maxWidth: CGFloat = 420

    @Environment(\.adTheme) private var theme
    let toast: ADToast
    let onAction: () -> Void

    var body: some View {
        HStack(spacing: theme.spacing.small) {
            if let systemImage = toast.systemImage {
                ADIcon(systemName: systemImage, textStyle: .body, color: toast.variant.symbolColor)
            }
            VStack(alignment: .leading, spacing: theme.spacing.extraSmall) {
                ADText(verbatim: String(localized: toast.title), style: .subheadline, weight: .semibold)
                if let message = toast.message {
                    ADText(verbatim: String(localized: message), style: .subheadline, color: \.secondaryLabel)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            if let action = toast.action {
                ADButton(action.title, variant: .bordered, role: action.role, action: onAction)
                    .controlSize(.small)
            }
        }
        .padding(.horizontal, theme.spacing.medium)
        .padding(.vertical, theme.spacing.small + theme.spacing.extraSmall)
        .frame(maxWidth: Self.maxWidth)
        .background(
            RoundedRectangle(cornerRadius: theme.shapes.large, style: .continuous)
                .fill(.regularMaterial)
                .adElevation(\.floating)
        )
        .accessibilityElement(children: .contain)
    }
}
