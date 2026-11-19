import SwiftUI

public struct MoonCard<Content: View>: View {
    @Environment(\.moonTheme) private var theme
    @Environment(\.moonColorScheme) private var colors
    private let variant: MoonCardVariant
    private let content: Content

    public init(variant: MoonCardVariant = .elevated, @ViewBuilder content: () -> Content) {
        self.variant = variant
        self.content = content()
    }

    public var body: some View {
        content
            .padding(theme.spacing.medium)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(background)
    }

    private var background: some View {
        let shape = RoundedRectangle(cornerRadius: theme.shapes.medium)
        return shape
            .fill(variant.containerColor(in: colors))
            .overlay(shape.strokeBorder(variant.borderColor(in: colors), lineWidth: theme.stroke.thin))
            .moonElevation(variant.elevation)
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(ColorScheme.allCases, id: \.self) { appearance in
            VStack(spacing: 16) {
                ForEach(MoonCardVariant.allCases, id: \.self) { variant in
                    MoonCard(variant: variant) {
                        VStack(alignment: .leading, spacing: 4) {
                            MoonText(verbatim: "\(variant)".capitalized, style: \.titleMedium)
                            MoonText("Supporting content for the card.", style: \.bodyMedium, color: \.onSurfaceVariant)
                        }
                    }
                }
            }
            .padding()
            .moonBackground(\.surface)
            .environment(\.colorScheme, appearance)
        }
    }
}
