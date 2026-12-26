import SwiftUI

public struct ADEmptyStateSymbol: View {
    private static let baseSize: CGFloat = 72

    @Environment(\.adTheme) private var theme
    @Environment(\.adColors) private var colors
    @ScaledMetric(relativeTo: .title) private var size = ADEmptyStateSymbol.baseSize
    private let systemName: String

    public init(systemName: String) {
        self.systemName = systemName
    }

    public var body: some View {
        ADIcon(systemName: systemName, textStyle: .title1, color: \.tint)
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
            ADEmptyStateSymbol(systemName: "tray")
                .padding()
                .frame(maxWidth: .infinity)
                .adBackground(\.groupedBackground)
                .environment(\.colorScheme, appearance)
        }
    }
}
