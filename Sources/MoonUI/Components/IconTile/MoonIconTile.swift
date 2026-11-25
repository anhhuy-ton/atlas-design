import SwiftUI

public struct MoonIconTile: View {
    private static let baseSize: CGFloat = 29

    @Environment(\.moonTheme) private var theme
    @ScaledMetric(relativeTo: .body) private var size = MoonIconTile.baseSize
    private let systemName: String
    private let color: MoonIconTileColor

    public init(systemName: String, color: MoonIconTileColor) {
        self.systemName = systemName
        self.color = color
    }

    public var body: some View {
        MoonIcon(systemName: systemName, textStyle: .subheadline, color: \.onStatus)
            .frame(width: size, height: size)
            .background(
                RoundedRectangle(cornerRadius: theme.shapes.small, style: .continuous)
                    .fill(color.color)
            )
            .accessibilityHidden(true)
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(ColorScheme.allCases, id: \.self) { appearance in
            HStack(spacing: 8) {
                ForEach(MoonIconTileColor.allCases, id: \.self) { color in
                    MoonIconTile(systemName: "star.fill", color: color)
                }
            }
            .padding()
            .moonBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
