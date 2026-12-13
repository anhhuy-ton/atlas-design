import SwiftUI

public struct MSIcon: View {
    @Environment(\.msColors) private var colors
    private let systemName: String
    private let scale: Image.Scale
    private let textStyle: MSTextStyle?
    private let color: KeyPath<MSColors, Color>?
    private let accessibilityLabel: LocalizedStringKey?

    public init(
        systemName: String,
        scale: Image.Scale = .medium,
        textStyle: MSTextStyle? = nil,
        color: KeyPath<MSColors, Color>? = \.secondaryLabel,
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
                    MSIcon(systemName: "star.fill", scale: .small, color: \.tint)
                    MSIcon(systemName: "star.fill", color: \.tint)
                    MSIcon(systemName: "star.fill", scale: .large, color: \.tint)
                }
                HStack(spacing: 16) {
                    MSIcon(systemName: "heart", accessibilityLabel: "Favorite")
                    MSIcon(systemName: "exclamationmark.circle", color: \.destructive)
                    MSIcon(systemName: "checkmark.seal.fill", textStyle: .title1, color: \.success)
                }
            }
            .padding()
            .frame(maxWidth: .infinity)
            .msBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
