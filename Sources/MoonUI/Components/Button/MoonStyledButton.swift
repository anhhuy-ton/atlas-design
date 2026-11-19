import SwiftUI

struct MoonStyledButton: View {
    @Environment(\.isEnabled) private var isEnabled
    @Environment(\.moonTheme) private var theme
    @Environment(\.moonColorScheme) private var colors
    @ScaledMetric private var height: CGFloat
    private let configuration: ButtonStyleConfiguration
    private let variant: MoonButtonVariant
    private let size: MoonButtonSize
    private let isIconOnly: Bool

    init(
        configuration: ButtonStyleConfiguration,
        variant: MoonButtonVariant,
        size: MoonButtonSize,
        isIconOnly: Bool
    ) {
        self.configuration = configuration
        self.variant = variant
        self.size = size
        self.isIconOnly = isIconOnly
        _height = ScaledMetric(wrappedValue: size.height)
    }

    var body: some View {
        configuration.label
            .moonTextStyle(\.labelLarge)
            .lineLimit(1)
            .foregroundColor(variant.contentColor(in: colors))
            .padding(.horizontal, isIconOnly ? 0 : size.horizontalPadding)
            .frame(minWidth: height, minHeight: height)
            .background(background)
            .contentShape(shape)
            .opacity(isEnabled ? 1 : theme.stateLayer.disabled)
    }

    private var shape: RoundedRectangle {
        RoundedRectangle(cornerRadius: theme.shapes.small)
    }

    private var background: some View {
        shape
            .fill(variant.containerColor(in: colors))
            .overlay(shape.fill(pressedColor))
            .overlay(shape.strokeBorder(variant.borderColor(in: colors), lineWidth: theme.stroke.thin))
            .moonElevation(variant.elevation)
    }

    private var pressedColor: Color {
        variant.contentColor(in: colors).opacity(configuration.isPressed ? theme.stateLayer.pressed : 0)
    }
}
