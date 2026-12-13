import SwiftUI

public struct MSProgressRing<Content: View>: View {
    private static var baseLineWidth: CGFloat { 12 }

    @Environment(\.msTheme) private var theme
    @Environment(\.msColors) private var colors
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @ScaledMetric(relativeTo: .body) private var lineWidth = MSProgressRing.baseLineWidth
    private let value: Int
    private let total: Int
    private let tint: KeyPath<MSColors, Color>
    private let content: Content

    public init(
        value: Int,
        total: Int,
        tint: KeyPath<MSColors, Color> = \.tint,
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
                .trim(from: 0, to: MSProgressBar.fraction(value, of: total))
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

public extension MSProgressRing where Content == EmptyView {
    init(value: Int, total: Int, tint: KeyPath<MSColors, Color> = \.tint) {
        self.init(value: value, total: total, tint: tint) { EmptyView() }
    }
}

#Preview {
    HStack(spacing: MSSpacing.standard.large) {
        MSProgressRing(value: 28, total: 30, tint: \.success) {
            Text(verbatim: "28")
                .msTextStyle(.largeTitle)
                .monospacedDigit()
        }
        MSProgressRing(value: 12, total: 30, tint: \.destructive)
    }
    .frame(height: 160)
    .padding(MSSpacing.standard.medium)
    .msBackground(\.groupedBackground)
}
