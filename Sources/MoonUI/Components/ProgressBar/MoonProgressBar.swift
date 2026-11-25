import SwiftUI

public struct MoonProgressBar: View {
    @Environment(\.moonColors) private var colors
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    private let value: Int
    private let total: Int
    private let passMark: Int?
    private let tint: KeyPath<MoonColors, Color>

    public init(value: Int, total: Int, passMark: Int? = nil, tint: KeyPath<MoonColors, Color> = \.tint) {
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
                Capsule().fill(colors.secondaryGroupedBackground)
                Capsule()
                    .fill(colors[keyPath: tint])
                    .frame(width: width * Self.fraction(value, of: total))
                if let passMark {
                    Rectangle()
                        .fill(colors.secondaryLabel)
                        .frame(width: MoonProgressBarMetrics.passMarkWidth, height: MoonProgressBarMetrics.passMarkHeight)
                        .offset(x: width * Self.fraction(passMark, of: total) - MoonProgressBarMetrics.passMarkWidth / 2)
                }
            }
            .animation(MoonMotion.standard.animation(\.standard, reduceMotion: reduceMotion), value: value)
        }
        .frame(height: MoonProgressBarMetrics.trackHeight)
        .padding(.vertical, MoonProgressBarMetrics.verticalInset)
        .accessibilityElement()
        .accessibilityValue(Text(verbatim: "\(value)/\(total)"))
    }
}

#Preview {
    VStack(spacing: MoonSpacing.standard.large) {
        MoonProgressBar(value: 120, total: 180)
        MoonProgressBar(value: 25, total: 30, passMark: 27, tint: \.destructive)
        MoonProgressBar(value: 0, total: 0)
    }
    .padding(MoonSpacing.standard.medium)
    .moonBackground(\.groupedBackground)
}
