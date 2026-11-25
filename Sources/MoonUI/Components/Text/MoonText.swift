import SwiftUI

public struct MoonText: View {
    @Environment(\.moonColors) private var colors
    private let text: Text
    private let style: MoonTextStyle
    private let weight: Font.Weight?
    private let color: KeyPath<MoonColors, Color>

    public init(
        _ key: LocalizedStringKey,
        style: MoonTextStyle = .body,
        weight: Font.Weight? = nil,
        color: KeyPath<MoonColors, Color> = \.label
    ) {
        self.init(text: Text(key), style: style, weight: weight, color: color)
    }

    public init(
        verbatim content: String,
        style: MoonTextStyle = .body,
        weight: Font.Weight? = nil,
        color: KeyPath<MoonColors, Color> = \.label
    ) {
        self.init(text: Text(verbatim: content), style: style, weight: weight, color: color)
    }

    private init(text: Text, style: MoonTextStyle, weight: Font.Weight?, color: KeyPath<MoonColors, Color>) {
        self.text = text
        self.style = style
        self.weight = weight
        self.color = color
    }

    public var body: some View {
        text
            .moonTextStyle(style, weight: weight)
            .foregroundStyle(colors[keyPath: color])
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(ColorScheme.allCases, id: \.self) { appearance in
            VStack(alignment: .leading, spacing: 8) {
                ForEach(MoonTextStyle.allCases, id: \.self) { style in
                    MoonText(verbatim: "\(style)", style: style)
                }
                MoonText("Secondary label", color: \.secondaryLabel)
                MoonText("Tint", weight: .semibold, color: \.tint)
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .moonBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
