import SwiftUI

public struct MSTextField: View {
    private static let baseHeight: CGFloat = 44

    @Environment(\.isEnabled) private var isEnabled
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.msTheme) private var theme
    @Environment(\.msColors) private var colors
    @FocusState private var isFocused: Bool
    @ScaledMetric private var height = MSTextField.baseHeight
    @Binding private var text: String
    private let label: LocalizedStringKey
    private let placeholder: LocalizedStringResource?
    private let variant: MSTextFieldVariant
    private let helperText: LocalizedStringKey?
    private let isError: Bool
    private let isSecure: Bool

    public init(
        _ label: LocalizedStringKey,
        text: Binding<String>,
        placeholder: LocalizedStringResource? = nil,
        variant: MSTextFieldVariant = .filled,
        helperText: LocalizedStringKey? = nil,
        isError: Bool = false,
        isSecure: Bool = false
    ) {
        self.label = label
        self._text = text
        self.placeholder = placeholder
        self.variant = variant
        self.helperText = helperText
        self.isError = isError
        self.isSecure = isSecure
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: theme.spacing.small) {
            if variant.showsLabel {
                MSText(label, style: .subheadline, color: isEnabled ? \.secondaryLabel : \.tertiaryLabel)
                    .accessibilityHidden(true)
            }
            field
            if let helperText {
                helper(helperText)
            }
        }
    }

    private var field: some View {
        input
            .msTextStyle(.body)
            .foregroundStyle(isEnabled ? colors.label : colors.tertiaryLabel)
            .focused($isFocused)
            .accessibilityLabel(Text(label))
            .padding(.horizontal, variant == .filled ? theme.spacing.medium : 0)
            .frame(maxWidth: .infinity, minHeight: height, alignment: .leading)
            .background(container)
            .contentShape(shape)
            .onTapGesture { isFocused = true }
            .animation(theme.motion.animation(\.standard, reduceMotion: reduceMotion), value: isFocused)
    }

    @ViewBuilder
    private var input: some View {
        if isSecure {
            SecureField("", text: $text, prompt: prompt)
        } else {
            TextField("", text: $text, prompt: prompt)
        }
    }

    private func helper(_ helperText: LocalizedStringKey) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: theme.spacing.extraSmall) {
            if isError {
                MSIcon(systemName: "exclamationmark.circle", textStyle: .footnote, color: \.destructive)
            }
            MSText(helperText, style: .footnote, color: isError ? \.destructive : \.secondaryLabel)
        }
    }

    private var prompt: Text? {
        placeholder.map { Text(verbatim: String(localized: $0)).foregroundStyle(colors.tertiaryLabel) }
    }

    private var shape: RoundedRectangle {
        RoundedRectangle(cornerRadius: theme.shapes.medium, style: .continuous)
    }

    private var container: some View {
        shape
            .fill(variant.containerColor(in: colors, isEnabled: isEnabled))
            .overlay(
                shape.strokeBorder(
                    variant.borderColor(in: colors, isFocused: isFocused, isError: isError),
                    lineWidth: theme.stroke.thick
                )
            )
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(ColorScheme.allCases, id: \.self) { appearance in
            VStack(spacing: 16) {
                MSTextField("Name", text: .constant(""), placeholder: "Jane Doe", helperText: "Shown on your profile.")
                MSTextField("Email", text: .constant("moon"), helperText: "Enter a valid email.", isError: true)
                MSTextField("Password", text: .constant("secret"), isSecure: true)
                MSTextField("Disabled", text: .constant("Read only"))
                    .disabled(true)
            }
            .padding()
            .msBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
