import SwiftUI

public struct MoonTextField: View {
    private static let baseHeight: CGFloat = 44
    private static let horizontalPadding: CGFloat = 12

    @Environment(\.isEnabled) private var isEnabled
    @Environment(\.moonTheme) private var theme
    @Environment(\.moonColorScheme) private var colors
    @FocusState private var isFocused: Bool
    @ScaledMetric private var height = MoonTextField.baseHeight
    @Binding private var text: String
    private let label: LocalizedStringKey
    private let placeholder: LocalizedStringResource?
    private let variant: MoonTextFieldVariant
    private let supportingText: LocalizedStringKey?
    private let isError: Bool

    public init(
        _ label: LocalizedStringKey,
        text: Binding<String>,
        placeholder: LocalizedStringResource? = nil,
        variant: MoonTextFieldVariant = .outlined,
        supportingText: LocalizedStringKey? = nil,
        isError: Bool = false
    ) {
        self.label = label
        self._text = text
        self.placeholder = placeholder
        self.variant = variant
        self.supportingText = supportingText
        self.isError = isError
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: theme.spacing.small) {
            MoonText(label, style: \.labelLarge, color: isError ? \.error : \.onSurface)
            field
            if let supportingText {
                MoonText(supportingText, style: \.bodyMedium, color: isError ? \.error : \.onSurfaceVariant)
            }
        }
        .opacity(isEnabled ? 1 : theme.stateLayer.disabled)
    }

    private var field: some View {
        TextField("", text: $text, prompt: prompt)
            .moonTextStyle(\.bodyLarge)
            .foregroundColor(colors.onSurface)
            .tint(colors.primary)
            .focused($isFocused)
            .accessibilityLabel(Text(label))
            .padding(.horizontal, Self.horizontalPadding)
            .frame(maxWidth: .infinity, minHeight: height, alignment: .leading)
            .background(container)
            .overlay(focusRing)
            .contentShape(shape)
            .onTapGesture { isFocused = true }
    }

    private var prompt: Text? {
        placeholder.map { Text(verbatim: String(localized: $0)).foregroundColor(colors.onSurfaceVariant) }
    }

    private var shape: RoundedRectangle {
        RoundedRectangle(cornerRadius: theme.shapes.small)
    }

    private var container: some View {
        shape
            .fill(containerColor)
            .overlay(shape.strokeBorder(borderColor, lineWidth: theme.stroke.thin))
            .moonElevation(variant == .outlined ? \.level1 : \.level0)
    }

    private var focusRing: some View {
        RoundedRectangle(cornerRadius: theme.shapes.small + theme.stroke.ring / 2)
            .stroke(accentColor.opacity(isFocused ? theme.stateLayer.focusRing : 0), lineWidth: theme.stroke.ring)
            .padding(-theme.stroke.ring / 2)
    }

    private var accentColor: Color {
        isError ? colors.error : colors.primary
    }

    private var containerColor: Color {
        switch variant {
        case .outlined: colors.surface
        case .filled: colors.surfaceContainerHighest
        }
    }

    private var borderColor: Color {
        if isError || isFocused { return accentColor }
        switch variant {
        case .outlined: return colors.outlineVariant
        case .filled: return .clear
        }
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(ColorScheme.allCases, id: \.self) { appearance in
            VStack(spacing: 16) {
                MoonTextField("Name", text: .constant(""), placeholder: "Jane Doe", supportingText: "Shown on your profile.")
                MoonTextField("Search", text: .constant(""), placeholder: "Search…", variant: .filled)
                MoonTextField("Email", text: .constant("moon"), supportingText: "Enter a valid email.", isError: true)
                MoonTextField("Disabled", text: .constant("Read only"))
                    .disabled(true)
            }
            .padding()
            .moonBackground(\.surface)
            .environment(\.colorScheme, appearance)
        }
    }
}
