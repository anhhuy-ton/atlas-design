import SwiftUI

public struct ADCard<Content: View>: View {
    @Environment(\.adTheme) private var theme
    @Environment(\.adColors) private var colors
    private let variant: ADCardVariant
    private let content: Content

    public init(variant: ADCardVariant = .grouped, @ViewBuilder content: () -> Content) {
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
                ForEach(ADCardVariant.allCases, id: \.self) { variant in
                    ADCard(variant: variant) {
                        VStack(alignment: .leading, spacing: 4) {
                            ADText(verbatim: "\(variant)".capitalized, style: .headline)
                            ADText("Supporting content for the card.", style: .subheadline, color: \.secondaryLabel)
                        }
                    }
                }
            }
            .padding()
            .adBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
