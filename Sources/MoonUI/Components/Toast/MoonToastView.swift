import SwiftUI

struct MoonToastView: View {
    private static let maxWidth: CGFloat = 420

    @Environment(\.moonTheme) private var theme
    @Environment(\.moonColors) private var colors
    let toast: MoonToast
    let onAction: () -> Void

    var body: some View {
        HStack(spacing: theme.spacing.small) {
            if let systemImage = toast.systemImage {
                MoonIcon(systemName: systemImage, size: .small, color: nil)
            }
            VStack(alignment: .leading, spacing: theme.spacing.extraSmall) {
                Text(verbatim: String(localized: toast.title))
                    .moonTextStyle(.subheadline)
                if let message = toast.message {
                    Text(verbatim: String(localized: message))
                        .moonTextStyle(.subheadline)
                        .foregroundColor(toast.variant.supportingColor(in: colors))
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            if let action = toast.action {
                MoonButton(action.title, variant: action.variant, role: action.role, action: onAction)
                    .controlSize(.small)
            }
        }
        .foregroundColor(toast.variant.contentColor(in: colors))
        .padding(theme.spacing.medium)
        .frame(maxWidth: Self.maxWidth)
        .background(background)
        .accessibilityElement(children: .contain)
    }

    private var background: some View {
        let shape = RoundedRectangle(cornerRadius: theme.shapes.small)
        return shape
            .fill(toast.variant.containerColor(in: colors))
            .overlay(shape.strokeBorder(toast.variant.borderColor(in: colors), lineWidth: theme.stroke.thin))
            .moonElevation(\.floating)
    }
}
