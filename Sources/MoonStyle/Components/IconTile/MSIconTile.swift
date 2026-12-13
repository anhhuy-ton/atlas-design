import SwiftUI

public struct MSIconTile: View {
    private static let baseSize: CGFloat = 29

    @Environment(\.msTheme) private var theme
    @ScaledMetric(relativeTo: .body) private var size = MSIconTile.baseSize
    private let systemName: String
    private let color: MSIconTileColor

    public init(systemName: String, color: MSIconTileColor) {
        self.systemName = systemName
        self.color = color
    }

    public var body: some View {
        MSIcon(systemName: systemName, textStyle: .subheadline, color: \.onStatus)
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
                ForEach(MSIconTileColor.allCases, id: \.self) { color in
                    MSIconTile(systemName: "star.fill", color: color)
                }
            }
            .padding()
            .msBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
