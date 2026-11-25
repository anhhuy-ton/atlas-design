import SwiftUI

struct MoonPressableLabel: View {
    @Environment(\.moonTheme) private var theme
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    let configuration: ButtonStyleConfiguration

    var body: some View {
        configuration.label
            .scaleEffect(configuration.isPressed && !reduceMotion ? theme.interaction.pressedScale : 1)
            .opacity(configuration.isPressed ? theme.interaction.pressedOpacity : 1)
            .animation(theme.motion.animation(\.press, reduceMotion: reduceMotion), value: configuration.isPressed)
    }
}
