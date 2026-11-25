import SwiftUI

public struct MoonCard<Content: View>: View {
    @Environment(\.moonTheme) private var theme
    @Environment(\.moonColors) private var colors
    private let variant: MoonCardVariant
    private let content: Content

    public init(variant: MoonCardVariant = .grouped, @ViewBuilder content: () -> Content) {
        self.variant = variant
        self.content = content()
    }

    public var body: some View {
        content
            .padding(theme.spacing.medium)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(background)
    }

    @ViewBuilder
    private var background: some View {
        let shape = RoundedRectangle(cornerRadius: theme.shapes.medium, style: .continuous)
        switch variant.background(in: colors) {
        case .color(let color): shape.fill(color)
        case .regularMaterial: shape.fill(.regularMaterial)
        }
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(ColorScheme.allCases, id: \.self) { appearance in
            VStack(spacing: 16) {
                ForEach(MoonCardVariant.allCases, id: \.self) { variant in
                    MoonCard(variant: variant) {
                        VStack(alignment: .leading, spacing: 4) {
                            MoonText(verbatim: "\(variant)".capitalized, style: .headline)
                            MoonText("Supporting content for the card.", style: .subheadline, color: \.secondaryLabel)
                        }
                    }
                }
            }
            .padding()
            .moonBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
