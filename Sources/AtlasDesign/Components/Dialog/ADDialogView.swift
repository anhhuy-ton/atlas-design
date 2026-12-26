import SwiftUI

struct ADDialogView: View {
    private static let maxWidth: CGFloat = 340
    private static let hiddenScale: CGFloat = 0.9

    @Environment(\.adTheme) private var theme
    @Environment(\.adColors) private var colors
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var isVisible = false
    let dialog: ADDialog
    let onDismiss: () -> Void

    var body: some View {
        ZStack {
            colors.scrim
                .opacity(isVisible ? 1 : 0)
                .ignoresSafeArea()
                .onTapGesture(perform: dismissFromScrim)
                .accessibilityHidden(true)
            card
                .scaleEffect(isVisible || reduceMotion ? 1 : Self.hiddenScale)
                .opacity(isVisible ? 1 : 0)
                .padding(theme.spacing.large)
        }
        .onAppear {
            withAnimation(animation) { isVisible = true }
        }
    }

    private var animation: Animation? {
        theme.motion.animation(\.playful, reduceMotion: reduceMotion)
    }

    private var card: some View {
        VStack(spacing: theme.spacing.large) {
            VStack(spacing: theme.spacing.small) {
                if let systemImage = dialog.systemImage {
                    ADIcon(systemName: systemImage, scale: .large, textStyle: .title1, color: dialog.symbolColor)
                        .padding(.bottom, theme.spacing.extraSmall)
                }
                ADText(verbatim: String(localized: dialog.title), style: .title3)
                if let message = dialog.message {
                    ADText(verbatim: String(localized: message), color: \.secondaryLabel)
                }
            }
            .multilineTextAlignment(.center)
            actions
        }
        .padding(theme.spacing.large)
        .frame(maxWidth: Self.maxWidth)
        .background(
            RoundedRectangle(cornerRadius: theme.shapes.extraLarge, style: .continuous)
                .fill(colors.secondaryGroupedBackground)
                .adElevation(\.floating)
        )
        .accessibilityElement(children: .contain)
        .accessibilityAddTraits(.isModal)
    }

    private var actions: some View {
        VStack(spacing: theme.spacing.small) {
            button(for: dialog.primaryAction, variant: .prominent)
            if let secondaryAction = dialog.secondaryAction {
                button(for: secondaryAction, variant: .plain)
            }
        }
    }

    private func button(for action: ADButtonAction, variant: ADButtonVariant) -> some View {
        ADButton(action.title, variant: variant, role: action.role, isFullWidth: true) {
            close(then: action.handler)
        }
    }

    private func dismissFromScrim() {
        guard dialog.isDismissible else { return }
        close(then: {})
    }

    private func close(then handler: @escaping () -> Void) {
        withAnimation(theme.motion.animation(\.standard, reduceMotion: reduceMotion)) {
            isVisible = false
        } completion: {
            onDismiss()
            handler()
        }
    }
}

#Preview {
    ADDialogView(
        dialog: ADDialog(
            "Delete project?",
            message: "This permanently deletes the project and its files.",
            systemImage: "trash",
            primaryAction: ADButtonAction("Delete", role: .destructive) {},
            secondaryAction: ADButtonAction("Cancel", role: .cancel) {}
        ),
        onDismiss: {}
    )
}
