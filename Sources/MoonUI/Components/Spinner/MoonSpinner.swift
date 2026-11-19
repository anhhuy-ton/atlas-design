import SwiftUI

public struct MoonSpinner: View {
    private static let arcLength: CGFloat = 0.75
    private static let rotationDuration: Double = 1

    @Environment(\.moonColorScheme) private var colors
    @State private var isRotating = false
    private let size: MoonSpinnerSize
    private let color: KeyPath<MoonColorScheme, Color>
    private let accessibilityLabel: LocalizedStringKey

    public init(
        size: MoonSpinnerSize = .medium,
        color: KeyPath<MoonColorScheme, Color> = \.onSurfaceVariant,
        accessibilityLabel: LocalizedStringKey = "Loading"
    ) {
        self.size = size
        self.color = color
        self.accessibilityLabel = accessibilityLabel
    }

    public var body: some View {
        Circle()
            .trim(from: 0, to: Self.arcLength)
            .stroke(colors[keyPath: color], style: StrokeStyle(lineWidth: size.lineWidth, lineCap: .round))
            .padding(size.lineWidth / 2)
            .frame(width: size.diameter, height: size.diameter)
            .rotationEffect(.degrees(isRotating ? 360 : 0))
            .animation(.linear(duration: Self.rotationDuration).repeatForever(autoreverses: false), value: isRotating)
            .onAppear { isRotating = true }
            .accessibilityElement()
            .accessibilityLabel(Text(accessibilityLabel))
            .accessibilityAddTraits(.updatesFrequently)
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(ColorScheme.allCases, id: \.self) { appearance in
            HStack(spacing: 24) {
                ForEach(MoonSpinnerSize.allCases, id: \.self) { size in
                    MoonSpinner(size: size)
                }
                MoonSpinner(color: \.tertiary)
            }
            .padding()
            .frame(maxWidth: .infinity)
            .moonBackground(\.surface)
            .environment(\.colorScheme, appearance)
        }
    }
}
