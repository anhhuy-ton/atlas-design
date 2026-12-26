import SwiftUI

public struct ADIconTile: View {
    private static let baseSize: CGFloat = 29

    @Environment(\.adTheme) private var theme
    @ScaledMetric(relativeTo: .body) private var size = ADIconTile.baseSize
    private let systemName: String
    private let color: ADIconTileColor

    public init(systemName: String, color: ADIconTileColor) {
        self.systemName = systemName
        self.color = color
    }

    public var body: some View {
        ADIcon(systemName: systemName, textStyle: .subheadline, color: \.onStatus)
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
                ForEach(ADIconTileColor.allCases, id: \.self) { color in
                    ADIconTile(systemName: "star.fill", color: color)
                }
            }
            .padding()
            .adBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
