import SwiftUI

struct MoonStyledButton: View {
    private static let baseMinHeight: CGFloat = 40
    private static let textVariantHorizontalPadding: CGFloat = 12

    @Environment(\.isEnabled) private var isEnabled
    @Environment(\.moonTheme) private var theme
    @Environment(\.moonColorScheme) private var colors
    @ScaledMetric private var minHeight = MoonStyledButton.baseMinHeight
    let configuration: ButtonStyleConfiguration
    let variant: MoonButtonVariant

    var body: some View {
        configuration.label
            .moonTextStyle(\.labelLarge)
            .lineLimit(1)
            .foregroundColor(contentColor)
            .padding(.horizontal, horizontalPadding)
            .frame(minHeight: minHeight)
            .background(background)
            .contentShape(Capsule())
    }

    private var background: some View {
        Capsule()
            .fill(containerColor)
            .overlay(Capsule().fill(stateLayerColor))
            .overlay(Capsule().strokeBorder(borderColor, lineWidth: theme.stroke.thin))
            .moonElevation(isEnabled ? variant.elevation : \.level0)
    }

    private var horizontalPadding: CGFloat {
        variant == .text ? Self.textVariantHorizontalPadding : theme.spacing.large
    }

    private var contentColor: Color {
        isEnabled ? variant.contentColor(in: colors) : disabledColor(theme.stateLayer.disabledContent)
    }

    private var containerColor: Color {
        guard variant.hasContainer else { return .clear }
        return isEnabled ? variant.containerColor(in: colors) : disabledColor(theme.stateLayer.disabledContainer)
    }

    private var borderColor: Color {
        guard variant.hasBorder else { return .clear }
        return isEnabled ? variant.borderColor(in: colors) : disabledColor(theme.stateLayer.disabledContainer)
    }

    private var stateLayerColor: Color {
        variant.contentColor(in: colors).opacity(configuration.isPressed ? theme.stateLayer.pressed : 0)
    }

    private func disabledColor(_ opacity: Double) -> Color {
        colors.onSurface.opacity(opacity)
    }
}
