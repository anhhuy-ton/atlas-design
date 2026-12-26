import SwiftUI

struct ADToastModifier: ViewModifier {
    private static let dismissDragDistance: CGFloat = 24

    @Environment(\.adTheme) private var theme
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Binding var toast: ADToast?

    func body(content: Content) -> some View {
        content
            .overlay(alignment: .top) {
                if let toast {
                    ADToastView(toast: toast) { perform(toast.action) }
                        .padding(.horizontal, theme.spacing.medium)
                        .padding(.top, theme.spacing.small)
                        .simultaneousGesture(dismissGesture)
                        .transition(transition)
                        .task(id: toast.id) { await autoDismiss(toast) }
                }
            }
            .animation(theme.motion.animation(\.playful, reduceMotion: reduceMotion), value: toast?.id)
    }

    private var transition: AnyTransition {
        reduceMotion ? .opacity : .move(edge: .top).combined(with: .opacity)
    }

    private var dismissGesture: some Gesture {
        DragGesture().onEnded { value in
            if value.translation.height < -Self.dismissDragDistance {
                toast = nil
            }
        }
    }

    private func perform(_ action: ADButtonAction?) {
        action?.handler()
        toast = nil
    }

    private func autoDismiss(_ shown: ADToast) async {
        AccessibilityNotification.Announcement(String(localized: shown.title)).post()
        do {
            try await Task.sleep(for: shown.duration)
        } catch {
            return
        }
        if toast?.id == shown.id {
            toast = nil
        }
    }
}
