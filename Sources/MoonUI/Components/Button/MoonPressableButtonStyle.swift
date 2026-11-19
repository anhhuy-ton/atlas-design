import SwiftUI

public struct MoonPressableButtonStyle: ButtonStyle {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    private let motion: MoonMotion

    public init(motion: MoonMotion = .standard) {
        self.motion = motion
    }

    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed && !reduceMotion ? motion.pressScale : 1)
            .animation(motion.press(reduceMotion: reduceMotion), value: configuration.isPressed)
    }
}
