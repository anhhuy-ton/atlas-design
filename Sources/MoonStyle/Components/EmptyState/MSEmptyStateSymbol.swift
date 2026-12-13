import SwiftUI

public struct MSEmptyStateSymbol: View {
    private static let baseSize: CGFloat = 72

    @Environment(\.msTheme) private var theme
    @Environment(\.msColors) private var colors
    @ScaledMetric(relativeTo: .title) private var size = MSEmptyStateSymbol.baseSize
    private let systemName: String

    public init(systemName: String) {
        self.systemName = systemName
    }

    public var body: some View {
        MSIcon(systemName: systemName, textStyle: .title1, color: \.tint)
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
            MSEmptyStateSymbol(systemName: "tray")
                .padding()
                .frame(maxWidth: .infinity)
                .msBackground(\.groupedBackground)
                .environment(\.colorScheme, appearance)
        }
    }
}
