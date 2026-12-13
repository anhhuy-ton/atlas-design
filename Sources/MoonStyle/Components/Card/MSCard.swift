import SwiftUI

public struct MSCard<Content: View>: View {
    @Environment(\.msTheme) private var theme
    @Environment(\.msColors) private var colors
    private let variant: MSCardVariant
    private let content: Content

    public init(variant: MSCardVariant = .grouped, @ViewBuilder content: () -> Content) {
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
                ForEach(MSCardVariant.allCases, id: \.self) { variant in
                    MSCard(variant: variant) {
                        VStack(alignment: .leading, spacing: 4) {
                            MSText(verbatim: "\(variant)".capitalized, style: .headline)
                            MSText("Supporting content for the card.", style: .subheadline, color: \.secondaryLabel)
                        }
                    }
                }
            }
            .padding()
            .msBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
