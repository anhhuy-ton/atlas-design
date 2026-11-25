import SwiftUI

public struct MoonBadge: View {
    private static let maximumCount = 99
    private static let baseCountSize: CGFloat = 20

    @Environment(\.moonTheme) private var theme
    @Environment(\.moonColors) private var colors
    @ScaledMetric(relativeTo: .caption) private var countSize = MoonBadge.baseCountSize
    private let label: Text?
    private let count: Int
    private let tone: MoonBadgeTone

    public init(count: Int) {
        self.label = nil
        self.count = count
        self.tone = .destructive
    }

    public init(_ label: LocalizedStringKey, tone: MoonBadgeTone = .neutral) {
        self.label = Text(label)
        self.count = 0
        self.tone = tone
    }

    nonisolated static func countText(_ count: Int) -> String? {
        guard count > 0 else { return nil }
        return count > maximumCount ? "\(maximumCount)+" : "\(count)"
    }

    public var body: some View {
        if let label {
            labelBadge(label)
        } else if let text = Self.countText(count) {
            countBadge(text)
        }
    }

    private func labelBadge(_ label: Text) -> some View {
        label
            .moonTextStyle(.caption1, weight: .semibold)
            .foregroundStyle(tone.foregroundColor(in: colors))
            .padding(.horizontal, theme.spacing.small)
            .padding(.vertical, theme.spacing.extraSmall)
            .background(
                RoundedRectangle(cornerRadius: theme.shapes.small, style: .continuous)
                    .fill(tone.backgroundColor(in: colors))
            )
    }

    private func countBadge(_ text: String) -> some View {
        Text(verbatim: text)
            .moonTextStyle(.caption1, weight: .semibold)
            .monospacedDigit()
            .foregroundStyle(colors.onStatus)
            .padding(.horizontal, theme.spacing.extraSmall)
            .frame(minWidth: countSize, minHeight: countSize)
            .background(Capsule().fill(colors.destructive))
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(ColorScheme.allCases, id: \.self) { appearance in
            VStack(spacing: 12) {
                HStack {
                    MoonBadge(count: 3)
                    MoonBadge(count: 42)
                    MoonBadge(count: 128)
                }
                HStack {
                    ForEach(MoonBadgeTone.allCases, id: \.self) { tone in
                        MoonBadge(LocalizedStringKey("\(tone)".capitalized), tone: tone)
                    }
                }
            }
            .padding()
            .moonBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
