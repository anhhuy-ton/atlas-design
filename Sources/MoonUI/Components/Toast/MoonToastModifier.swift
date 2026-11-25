import SwiftUI

struct MoonToastModifier: ViewModifier {
    private static let dismissDragDistance: CGFloat = 24

    @Environment(\.moonTheme) private var theme
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Binding var toast: MoonToast?

    func body(content: Content) -> some View {
        content
            .overlay(alignment: .top) {
                if let toast {
                    MoonToastView(toast: toast) { perform(toast.action) }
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

    private func perform(_ action: MoonButtonAction?) {
        action?.handler()
        toast = nil
    }

    private func autoDismiss(_ shown: MoonToast) async {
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
