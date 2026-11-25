import SwiftUI

public struct MoonIcon: View {
    @Environment(\.moonColors) private var colors
    private let systemName: String
    private let scale: Image.Scale
    private let textStyle: MoonTextStyle?
    private let color: KeyPath<MoonColors, Color>?
    private let accessibilityLabel: LocalizedStringKey?

    public init(
        systemName: String,
        scale: Image.Scale = .medium,
        textStyle: MoonTextStyle? = nil,
        color: KeyPath<MoonColors, Color>? = \.secondaryLabel,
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
                    MoonIcon(systemName: "star.fill", scale: .small, color: \.tint)
                    MoonIcon(systemName: "star.fill", color: \.tint)
                    MoonIcon(systemName: "star.fill", scale: .large, color: \.tint)
                }
                HStack(spacing: 16) {
                    MoonIcon(systemName: "heart", accessibilityLabel: "Favorite")
                    MoonIcon(systemName: "exclamationmark.circle", color: \.destructive)
                    MoonIcon(systemName: "checkmark.seal.fill", textStyle: .title1, color: \.success)
                }
            }
            .padding()
            .frame(maxWidth: .infinity)
            .moonBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
