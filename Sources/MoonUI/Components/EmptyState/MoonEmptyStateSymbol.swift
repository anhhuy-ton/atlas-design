import SwiftUI

public struct MoonEmptyStateSymbol: View {
    private static let baseSize: CGFloat = 72

    @Environment(\.moonTheme) private var theme
    @Environment(\.moonColors) private var colors
    @ScaledMetric(relativeTo: .title) private var size = MoonEmptyStateSymbol.baseSize
    private let systemName: String

    public init(systemName: String) {
        self.systemName = systemName
    }

    public var body: some View {
        MoonIcon(systemName: systemName, textStyle: .title1, color: \.tint)
            .frame(width: size, height: size)
            .background(
                RoundedRectangle(cornerRadius: theme.shapes.extraLarge, style: .continuous)
                    .fill(colors.tintFill)
            )
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(ColorScheme.allCases, id: \.self) { appearance in
            MoonEmptyStateSymbol(systemName: "tray")
                .padding()
                .frame(maxWidth: .infinity)
                .moonBackground(\.groupedBackground)
                .environment(\.colorScheme, appearance)
        }
    }
}
