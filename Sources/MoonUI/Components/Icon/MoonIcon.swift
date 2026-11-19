import SwiftUI

public struct MoonIcon: View {
    @Environment(\.moonColorScheme) private var colors
    @ScaledMetric private var dimension: CGFloat
    private let systemName: String
    private let color: KeyPath<MoonColorScheme, Color>?
    private let accessibilityLabel: LocalizedStringKey?

    public init(
        systemName: String,
        size: MoonIconSize = .medium,
        color: KeyPath<MoonColorScheme, Color>? = \.onSurfaceVariant,
        accessibilityLabel: LocalizedStringKey? = nil
    ) {
        self.systemName = systemName
        self.color = color
        self.accessibilityLabel = accessibilityLabel
        _dimension = ScaledMetric(wrappedValue: size.points, relativeTo: .body)
    }

    public var body: some View {
        if let color {
            icon.foregroundColor(colors[keyPath: color])
        } else {
            icon
        }
    }

    private var icon: some View {
        Image(systemName: systemName)
            .font(.system(size: dimension))
            .fontWeight(.semibold)
            .frame(width: dimension, height: dimension)
            .accessibilityHidden(accessibilityLabel == nil)
            .accessibilityLabel(accessibilityLabel.map { Text($0) } ?? Text(verbatim: systemName))
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(ColorScheme.allCases, id: \.self) { appearance in
            HStack(spacing: 16) {
                ForEach(MoonIconSize.allCases, id: \.self) { size in
                    MoonIcon(systemName: "star.fill", size: size, color: \.primary)
                }
                MoonIcon(systemName: "heart", accessibilityLabel: "Favorite")
                MoonIcon(systemName: "exclamationmark.circle", color: \.error)
            }
            .padding()
            .frame(maxWidth: .infinity)
            .moonBackground(\.surface)
            .environment(\.colorScheme, appearance)
        }
    }
}
