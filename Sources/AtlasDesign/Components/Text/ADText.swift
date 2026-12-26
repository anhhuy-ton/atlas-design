import SwiftUI

public struct ADText: View {
    @Environment(\.adColors) private var colors
    private let text: Text
    private let style: ADTextStyle
    private let weight: Font.Weight?
    private let color: KeyPath<ADColors, Color>

    public init(
        _ key: LocalizedStringKey,
        style: ADTextStyle = .body,
        weight: Font.Weight? = nil,
        color: KeyPath<ADColors, Color> = \.label
    ) {
        self.init(text: Text(key), style: style, weight: weight, color: color)
    }

    public init(
        verbatim content: String,
        style: ADTextStyle = .body,
        weight: Font.Weight? = nil,
        color: KeyPath<ADColors, Color> = \.label
    ) {
        self.init(text: Text(verbatim: content), style: style, weight: weight, color: color)
    }

    private init(text: Text, style: ADTextStyle, weight: Font.Weight?, color: KeyPath<ADColors, Color>) {
        self.text = text
        self.style = style
        self.weight = weight
        self.color = color
    }

    public var body: some View {
        text
            .adTextStyle(style, weight: weight)
            .foregroundStyle(colors[keyPath: color])
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(ColorScheme.allCases, id: \.self) { appearance in
            VStack(alignment: .leading, spacing: 8) {
                ForEach(ADTextStyle.allCases, id: \.self) { style in
                    ADText(verbatim: "\(style)", style: style)
                }
                ADText("Secondary label", color: \.secondaryLabel)
                ADText("Tint", weight: .semibold, color: \.tint)
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .adBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
