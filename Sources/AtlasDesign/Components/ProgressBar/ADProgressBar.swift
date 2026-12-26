import SwiftUI

public struct ADProgressBar: View {
    @Environment(\.adTheme) private var theme
    @Environment(\.adColors) private var colors
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    private let value: Int
    private let total: Int
    private let passMark: Int?
    private let tint: KeyPath<ADColors, Color>

    public init(value: Int, total: Int, passMark: Int? = nil, tint: KeyPath<ADColors, Color> = \.tint) {
        self.value = value
        self.total = total
        self.passMark = passMark
        self.tint = tint
    }

    public static func fraction(_ value: Int, of total: Int) -> Double {
        guard total > 0 else { return 0 }
        return min(max(Double(value) / Double(total), 0), 1)
    }

    public var body: some View {
        GeometryReader { proxy in
            let width = proxy.size.width
            ZStack(alignment: .leading) {
                Capsule().fill(colors.quaternaryFill)
                Capsule()
                    .fill(colors[keyPath: tint])
                    .frame(width: width * Self.fraction(value, of: total))
                if let passMark {
                    Rectangle()
                        .fill(colors.secondaryLabel)
                        .frame(width: theme.stroke.thin, height: ADProgressBarMetrics.passMarkHeight)
                        .offset(x: width * Self.fraction(passMark, of: total) - theme.stroke.thin / 2)
                }
            }
            .animation(theme.motion.animation(\.standard, reduceMotion: reduceMotion), value: value)
        }
        .frame(height: ADProgressBarMetrics.trackHeight)
        .padding(.vertical, ADProgressBarMetrics.verticalInset)
        .accessibilityElement()
        .accessibilityValue(Text(verbatim: "\(value)/\(total)"))
    }
}

#Preview {
    VStack(spacing: ADSpacing.standard.large) {
        ADProgressBar(value: 120, total: 180)
        ADProgressBar(value: 25, total: 30, passMark: 27, tint: \.destructive)
        ADProgressBar(value: 0, total: 0)
    }
    .padding(ADSpacing.standard.medium)
    .adBackground(\.groupedBackground)
}
