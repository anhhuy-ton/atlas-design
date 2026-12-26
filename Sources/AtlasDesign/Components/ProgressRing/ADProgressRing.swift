import SwiftUI

public struct ADProgressRing<Content: View>: View {
    private static var baseLineWidth: CGFloat { 12 }

    @Environment(\.adTheme) private var theme
    @Environment(\.adColors) private var colors
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @ScaledMetric(relativeTo: .body) private var lineWidth = ADProgressRing.baseLineWidth
    private let value: Int
    private let total: Int
    private let tint: KeyPath<ADColors, Color>
    private let content: Content

    public init(
        value: Int,
        total: Int,
        tint: KeyPath<ADColors, Color> = \.tint,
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
                .trim(from: 0, to: ADProgressBar.fraction(value, of: total))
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

public extension ADProgressRing where Content == EmptyView {
    init(value: Int, total: Int, tint: KeyPath<ADColors, Color> = \.tint) {
        self.init(value: value, total: total, tint: tint) { EmptyView() }
    }
}

#Preview {
    HStack(spacing: ADSpacing.standard.large) {
        ADProgressRing(value: 28, total: 30, tint: \.success) {
            Text(verbatim: "28")
                .adTextStyle(.largeTitle)
                .monospacedDigit()
        }
        ADProgressRing(value: 12, total: 30, tint: \.destructive)
    }
    .frame(height: 160)
    .padding(ADSpacing.standard.medium)
    .adBackground(\.groupedBackground)
}
