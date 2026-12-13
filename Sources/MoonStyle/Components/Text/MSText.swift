import SwiftUI

public struct MSText: View {
    @Environment(\.msColors) private var colors
    private let text: Text
    private let style: MSTextStyle
    private let weight: Font.Weight?
    private let color: KeyPath<MSColors, Color>

    public init(
        _ key: LocalizedStringKey,
        style: MSTextStyle = .body,
        weight: Font.Weight? = nil,
        color: KeyPath<MSColors, Color> = \.label
    ) {
        self.init(text: Text(key), style: style, weight: weight, color: color)
    }

    public init(
        verbatim content: String,
        style: MSTextStyle = .body,
        weight: Font.Weight? = nil,
        color: KeyPath<MSColors, Color> = \.label
    ) {
        self.init(text: Text(verbatim: content), style: style, weight: weight, color: color)
    }

    private init(text: Text, style: MSTextStyle, weight: Font.Weight?, color: KeyPath<MSColors, Color>) {
        self.text = text
        self.style = style
        self.weight = weight
        self.color = color
    }

    public var body: some View {
        text
            .msTextStyle(style, weight: weight)
            .foregroundStyle(colors[keyPath: color])
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(ColorScheme.allCases, id: \.self) { appearance in
            VStack(alignment: .leading, spacing: 8) {
                ForEach(MSTextStyle.allCases, id: \.self) { style in
                    MSText(verbatim: "\(style)", style: style)
                }
                MSText("Secondary label", color: \.secondaryLabel)
                MSText("Tint", weight: .semibold, color: \.tint)
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .msBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
