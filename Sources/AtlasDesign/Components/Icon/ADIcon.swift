import SwiftUI

public struct ADIcon: View {
    @Environment(\.adColors) private var colors
    private let systemName: String
    private let scale: Image.Scale
    private let textStyle: ADTextStyle?
    private let color: KeyPath<ADColors, Color>?
    private let accessibilityLabel: LocalizedStringKey?

    public init(
        systemName: String,
        scale: Image.Scale = .medium,
        textStyle: ADTextStyle? = nil,
        color: KeyPath<ADColors, Color>? = \.secondaryLabel,
        accessibilityLabel: LocalizedStringKey? = nil
    ) {
        self.systemName = systemName
        self.scale = scale
        self.textStyle = textStyle
        self.color = color
        self.accessibilityLabel = accessibilityLabel
    }

    public var body: some View {
        if let color {
            icon.foregroundStyle(colors[keyPath: color])
        } else {
            icon
        }
    }

    @ViewBuilder
    private var icon: some View {
        if let textStyle {
            symbol.font(textStyle.font(weight: .medium))
        } else {
            symbol.fontWeight(.medium)
        }
    }

    private var symbol: some View {
        Image(systemName: systemName)
            .imageScale(scale)
            .accessibilityHidden(accessibilityLabel == nil)
            .accessibilityLabel(accessibilityLabel.map { Text($0) } ?? Text(verbatim: systemName))
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(ColorScheme.allCases, id: \.self) { appearance in
            VStack(spacing: 16) {
                HStack(spacing: 16) {
                    ADIcon(systemName: "star.fill", scale: .small, color: \.tint)
                    ADIcon(systemName: "star.fill", color: \.tint)
                    ADIcon(systemName: "star.fill", scale: .large, color: \.tint)
                }
                HStack(spacing: 16) {
                    ADIcon(systemName: "heart", accessibilityLabel: "Favorite")
                    ADIcon(systemName: "exclamationmark.circle", color: \.destructive)
                    ADIcon(systemName: "checkmark.seal.fill", textStyle: .title1, color: \.success)
                }
            }
            .padding()
            .frame(maxWidth: .infinity)
            .adBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
