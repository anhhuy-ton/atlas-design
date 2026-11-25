import SwiftUI

struct MoonPlaceholderModifier: ViewModifier {
    private static let dimmedOpacity = 0.5

    @Environment(\.moonTheme) private var theme
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var isDimmed = false
    let isActive: Bool

    func body(content: Content) -> some View {
        content
            .redacted(reason: isActive ? .placeholder : [])
            .opacity(isActive && isDimmed ? Self.dimmedOpacity : 1)
            .allowsHitTesting(!isActive)
            .accessibilityHidden(isActive)
            .onAppear(perform: updatePulse)
            .onChange(of: isActive) { updatePulse() }
    }

    private func updatePulse() {
        guard isActive, !reduceMotion else {
            isDimmed = false
            return
        }
        withAnimation(theme.motion.pulse) { isDimmed = true }
    }
}
