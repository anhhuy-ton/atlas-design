import SwiftUI

public struct MoonText: View {
    @Environment(\.moonColorScheme) private var colors
    private let text: Text
    private let style: KeyPath<MoonTypography, MoonTextStyle>
    private let color: KeyPath<MoonColorScheme, Color>

    public init(
        _ key: LocalizedStringKey,
        style: KeyPath<MoonTypography, MoonTextStyle> = \.bodyLarge,
        color: KeyPath<MoonColorScheme, Color> = \.onSurface
    ) {
        self.init(text: Text(key), style: style, color: color)
    }

    public init(
        verbatim content: String,
        style: KeyPath<MoonTypography, MoonTextStyle> = \.bodyLarge,
        color: KeyPath<MoonColorScheme, Color> = \.onSurface
    ) {
        self.init(text: Text(verbatim: content), style: style, color: color)
    }

    private init(
        text: Text,
        style: KeyPath<MoonTypography, MoonTextStyle>,
        color: KeyPath<MoonColorScheme, Color>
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
                MoonText("Display Small", style: \.displaySmall)
                MoonText("Headline Medium", style: \.headlineMedium)
                MoonText("Title Large", style: \.titleLarge)
                MoonText("Title Medium", style: \.titleMedium, color: \.primary)
                MoonText("Body Large", style: \.bodyLarge)
                MoonText("Body Medium", style: \.bodyMedium, color: \.onSurfaceVariant)
                MoonText("Label Small", style: \.labelSmall, color: \.tertiary)
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .moonBackground(\.surface)
            .environment(\.colorScheme, appearance)
        }
    }
}
