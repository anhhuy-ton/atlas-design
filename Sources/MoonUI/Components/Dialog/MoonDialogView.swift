import SwiftUI

struct MoonDialogView: View {
    private static let maxWidth: CGFloat = 512
    private static let hiddenScale: CGFloat = 0.95

    @Environment(\.moonTheme) private var theme
    @Environment(\.moonColorScheme) private var colors
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var isVisible = false
    let dialog: MoonDialog
    let onDismiss: () -> Void

    var body: some View {
        ZStack {
            colors.scrim
                .opacity(isVisible ? theme.stateLayer.scrim : 0)
                .ignoresSafeArea()
                .onTapGesture(perform: dismissFromScrim)
                .accessibilityHidden(true)
            card
                .scaleEffect(isVisible || reduceMotion ? 1 : Self.hiddenScale)
                .opacity(isVisible ? 1 : 0)
                .padding(theme.spacing.medium)
        }
        .onAppear {
            withAnimation(.snappy) { isVisible = true }
        }
    }

    private var card: some View {
        VStack(alignment: .leading, spacing: theme.spacing.large) {
            VStack(alignment: .leading, spacing: theme.spacing.small) {
                Text(verbatim: String(localized: dialog.title))
                    .moonTextStyle(\.titleMedium)
                    .foregroundColor(colors.onSurface)
                if let message = dialog.message {
                    Text(verbatim: String(localized: message))
                        .moonTextStyle(\.bodyMedium)
                        .foregroundColor(colors.onSurfaceVariant)
                }
            }
            footer
        }
        .padding(theme.spacing.large)
        .frame(maxWidth: Self.maxWidth, alignment: .leading)
        .background(cardBackground)
        .accessibilityElement(children: .contain)
        .accessibilityAddTraits(.isModal)
    }

    private var footer: some View {
        ViewThatFits(in: .horizontal) {
            HStack(spacing: theme.spacing.small) {
                Spacer(minLength: 0)
                secondaryButton
                primaryButton
            }
            VStack(alignment: .trailing, spacing: theme.spacing.small) {
                primaryButton
                secondaryButton
            }
            .frame(maxWidth: .infinity, alignment: .trailing)
        }
    }

    private var primaryButton: some View {
        button(for: dialog.primaryAction)
    }

    @ViewBuilder
    private var secondaryButton: some View {
        if let secondaryAction = dialog.secondaryAction {
            button(for: secondaryAction)
        }
    }

    private func button(for action: MoonButtonAction) -> some View {
        MoonButton(action.title, variant: action.variant) {
            close(then: action.handler)
        }
    }

    private var cardBackground: some View {
        let shape = RoundedRectangle(cornerRadius: theme.shapes.medium)
        return shape
            .fill(colors.surface)
            .overlay(shape.strokeBorder(colors.outlineVariant, lineWidth: theme.stroke.thin))
            .moonElevation(\.level4)
    }

    private func dismissFromScrim() {
        guard dialog.isDismissible else { return }
        close(then: {})
    }

    private func close(then handler: @escaping () -> Void) {
        withAnimation(.snappy) {
            isVisible = false
        } completion: {
            onDismiss()
            handler()
        }
    }
}

#Preview {
    MoonDialogView(
        dialog: MoonDialog(
            "Delete project?",
            message: "This permanently deletes the project and its files.",
            primaryAction: MoonButtonAction("Delete") {},
            secondaryAction: MoonButtonAction("Cancel", variant: .outlined) {}
        ),
        onDismiss: {}
    )
}
