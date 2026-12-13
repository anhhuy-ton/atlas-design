import SwiftUI

public struct MoonProgressRing<Content: View>: View {
    private static var baseLineWidth: CGFloat { 12 }

    @Environment(\.moonTheme) private var theme
    @Environment(\.moonColors) private var colors
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @ScaledMetric(relativeTo: .body) private var lineWidth = MoonProgressRing.baseLineWidth
    private let value: Int
    private let total: Int
    private let tint: KeyPath<MoonColors, Color>
    private let content: Content

    public init(
        value: Int,
        total: Int,
        tint: KeyPath<MoonColors, Color> = \.tint,
        @ViewBuilder content: () -> Content
    ) {
        self.value = value
        self.total = total
        self.tint = tint
        self.content = content()
    }

    public var body: some View {
        ZStack {
            Circle()
                .stroke(colors.quaternaryFill, lineWidth: lineWidth)
            Circle()
                .trim(from: 0, to: MoonProgressBar.fraction(value, of: total))
                .stroke(colors[keyPath: tint], style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .animation(theme.motion.animation(\.standard, reduceMotion: reduceMotion), value: value)
            content
                .padding(lineWidth + theme.spacing.small)
        }
        .aspectRatio(1, contentMode: .fit)
        .accessibilityElement(children: .combine)
        .accessibilityValue(Text(verbatim: "\(value)/\(total)"))
    }
}

public extension MoonProgressRing where Content == EmptyView {
    init(value: Int, total: Int, tint: KeyPath<MoonColors, Color> = \.tint) {
        self.init(value: value, total: total, tint: tint) { EmptyView() }
    }
}

#Preview {
    HStack(spacing: MoonSpacing.standard.large) {
        MoonProgressRing(value: 28, total: 30, tint: \.success) {
            Text(verbatim: "28")
                .moonTextStyle(.largeTitle)
                .monospacedDigit()
        }
        MoonProgressRing(value: 12, total: 30, tint: \.destructive)
    }
    .frame(height: 160)
    .padding(MoonSpacing.standard.medium)
    .moonBackground(\.groupedBackground)
}
