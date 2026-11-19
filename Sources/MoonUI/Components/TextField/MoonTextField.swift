import SwiftUI

public struct MoonTextField: View {
    private static let baseMinHeight: CGFloat = 56

    @Environment(\.isEnabled) private var isEnabled
    @Environment(\.moonTheme) private var theme
    @Environment(\.moonColorScheme) private var colors
    @FocusState private var isFocused: Bool
    @ScaledMetric private var minHeight = MoonTextField.baseMinHeight
    @Binding private var text: String
    private let label: LocalizedStringKey
    private let variant: MoonTextFieldVariant
    private let supportingText: LocalizedStringKey?
    private let isError: Bool

    public init(
        _ label: LocalizedStringKey,
        text: Binding<String>,
        variant: MoonTextFieldVariant = .outlined,
        supportingText: LocalizedStringKey? = nil,
        isError: Bool = false
    ) {
        self.label = label
        self._text = text
        self.variant = variant
        self.supportingText = supportingText
        self.isError = isError
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: theme.spacing.extraSmall) {
            field
            if let supportingText {
                MoonText(supportingText, style: \.bodySmall, color: isError ? \.error : \.onSurfaceVariant)
                    .padding(.horizontal, theme.spacing.medium)
            }
        }
        .animation(.default, value: isLabelFloating)
    }

    private var field: some View {
        VStack(alignment: .leading) {
            if isLabelFloating {
                Text(label)
                    .moonTextStyle(\.bodySmall)
                    .foregroundColor(labelColor)
            }
            TextField("", text: $text, prompt: isLabelFloating ? nil : Text(label).foregroundColor(labelColor))
                .moonTextStyle(\.bodyLarge)
                .foregroundColor(inputColor)
                .tint(colors.primary)
                .focused($isFocused)
                .accessibilityLabel(Text(label))
        }
        .padding(.horizontal, theme.spacing.medium)
        .padding(.vertical, theme.spacing.small)
        .frame(maxWidth: .infinity, minHeight: minHeight, alignment: .leading)
        .background(container)
        .contentShape(Rectangle())
        .onTapGesture { isFocused = true }
    }

    @ViewBuilder
    private var container: some View {
        let shape = RoundedRectangle(cornerRadius: theme.shapes.extraSmall)
        switch variant {
        case .outlined:
            shape.strokeBorder(indicatorColor, lineWidth: indicatorWidth)
        case .filled:
            shape
                .fill(colors.surfaceContainerHighest)
                .overlay(alignment: .bottom) {
                    Rectangle()
                        .fill(indicatorColor)
                        .frame(height: indicatorWidth)
                }
                .clipShape(shape)
        }
    }

    private var isLabelFloating: Bool {
        isFocused || !text.isEmpty
    }

    private var indicatorWidth: CGFloat {
        isFocused ? theme.stroke.thick : theme.stroke.thin
    }

    private var indicatorColor: Color {
        guard isEnabled else { return colors.onSurface.opacity(theme.stateLayer.disabledContainer) }
        if isError { return colors.error }
        if isFocused { return colors.primary }
        return variant == .outlined ? colors.outline : colors.onSurfaceVariant
    }

    private var labelColor: Color {
        guard isEnabled else { return colors.onSurface.opacity(theme.stateLayer.disabledContent) }
        if isError { return colors.error }
        return isFocused ? colors.primary : colors.onSurfaceVariant
    }

    private var inputColor: Color {
        isEnabled ? colors.onSurface : colors.onSurface.opacity(theme.stateLayer.disabledContent)
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(ColorScheme.allCases, id: \.self) { appearance in
            VStack(spacing: 16) {
                MoonTextField("Name", text: .constant(""), supportingText: "Required")
                MoonTextField("Email", text: .constant("moon@example.com"), variant: .filled)
                MoonTextField("Email", text: .constant("moon@example.com"), supportingText: "Invalid email", isError: true)
                MoonTextField("Disabled", text: .constant("moon@example.com"), variant: .filled)
                    .disabled(true)
            }
            .padding()
            .moonBackground(\.surface)
            .environment(\.colorScheme, appearance)
        }
    }
}
