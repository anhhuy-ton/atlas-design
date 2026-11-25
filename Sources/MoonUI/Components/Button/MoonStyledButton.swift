import SwiftUI

struct MoonStyledButton: View {
    @Environment(\.isEnabled) private var isEnabled
    @Environment(\.controlSize) private var controlSize
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.moonTheme) private var theme
    @Environment(\.moonColors) private var colors
    @ScaledMetric(relativeTo: .body) private var scale: CGFloat = 1
    private let configuration: ButtonStyleConfiguration
    private let variant: MoonButtonVariant
    private let isIconOnly: Bool
    private let isFullWidth: Bool

    init(configuration: ButtonStyleConfiguration, variant: MoonButtonVariant, isIconOnly: Bool, isFullWidth: Bool) {
        self.configuration = configuration
        self.variant = variant
        self.isIconOnly = isIconOnly
        self.isFullWidth = isFullWidth
    }

    var body: some View {
        configuration.label
            .moonTextStyle(metrics.textStyle, weight: metrics.weight)
            .multilineTextAlignment(.center)
            .foregroundStyle(contentColor)
            .tint(contentColor)
            .padding(.horizontal, isIconOnly ? 0 : metrics.horizontalPadding)
            .frame(minWidth: height, maxWidth: isFullWidth ? .infinity : nil, minHeight: height)
            .background(shape.fill(variant.containerColor(in: colors, role: configuration.role, isEnabled: isEnabled)))
            .contentShape(shape)
            .opacity(configuration.isPressed ? theme.interaction.pressedOpacity : 1)
            .animation(theme.motion.animation(\.press, reduceMotion: reduceMotion), value: configuration.isPressed)
            .padding(.vertical, hitInset)
            .contentShape(Rectangle())
            .padding(.vertical, -hitInset)
    }

    private var metrics: MoonButtonMetrics {
        MoonButtonMetrics(controlSize: controlSize)
    }

    private var height: CGFloat {
        metrics.height * scale
    }

    private var hitInset: CGFloat {
        metrics.hitInset(forHeight: height)
    }

    private var contentColor: Color {
        variant.contentColor(in: colors, role: configuration.role, isEnabled: isEnabled)
    }

    private var shape: RoundedRectangle {
        RoundedRectangle(cornerRadius: metrics.isCapsule ? height / 2 : theme.shapes.medium, style: .continuous)
    }
}
