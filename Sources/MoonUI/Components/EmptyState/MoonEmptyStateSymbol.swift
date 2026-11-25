import SwiftUI

public struct MoonEmptyStateSymbol: View {
    private static let baseSize: CGFloat = 40

    @Environment(\.moonTheme) private var theme
    @Environment(\.moonColors) private var colors
    @ScaledMetric private var size = MoonEmptyStateSymbol.baseSize
    private let systemName: String

    public init(systemName: String) {
        self.systemName = systemName
    }

    public var body: some View {
        MoonIcon(systemName: systemName, scale: .large, textStyle: .title1, color: \.label)
            .frame(width: size, height: size)
            .background(
                RoundedRectangle(cornerRadius: theme.shapes.small)
                    .fill(colors.tertiaryFill)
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
