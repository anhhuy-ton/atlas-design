import SwiftUI

public struct MoonText: View {
    @Environment(\.moonColors) private var colors
    private let text: Text
    private let style: MoonTextStyle
    private let color: KeyPath<MoonColors, Color>

    public init(
        _ key: LocalizedStringKey,
        style: MoonTextStyle = .body,
        color: KeyPath<MoonColors, Color> = \.label
    ) {
        self.init(text: Text(key), style: style, color: color)
    }

    public init(
        verbatim content: String,
        style: MoonTextStyle = .body,
        color: KeyPath<MoonColors, Color> = \.label
    ) {
        self.init(text: Text(verbatim: content), style: style, color: color)
    }

    private init(
        text: Text,
        style: MoonTextStyle,
        color: KeyPath<MoonColors, Color>
    ) {
        self.text = text
        self.style = style
        self.color = color
    }

    public var body: some View {
        text
            .moonTextStyle(style)
            .foregroundColor(colors[keyPath: color])
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(ColorScheme.allCases, id: \.self) { appearance in
            VStack(alignment: .leading, spacing: 8) {
                MoonText("Display Small", style: .largeTitle)
                MoonText("Headline Medium", style: .title1)
                MoonText("Title Large", style: .title2)
                MoonText("Title Medium", style: .headline, color: \.tint)
                MoonText("Body Large", style: .body)
                MoonText("Body Medium", style: .subheadline, color: \.secondaryLabel)
                MoonText("Label Small", style: .caption2, color: \.warning)
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .moonBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
