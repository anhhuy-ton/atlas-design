import SwiftUI

public struct MSBadge: View {
    private static let maximumCount = 99
    private static let baseCountSize: CGFloat = 20

    @Environment(\.msTheme) private var theme
    @Environment(\.msColors) private var colors
    @ScaledMetric(relativeTo: .caption) private var countSize = MSBadge.baseCountSize
    private let label: Text?
    private let count: Int
    private let tone: MSBadgeTone

    public init(count: Int) {
        self.label = nil
        self.count = count
        self.tone = .destructive
    }

    public init(_ label: LocalizedStringKey, tone: MSBadgeTone = .neutral) {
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
            .msTextStyle(.caption1, weight: .semibold)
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
            .msTextStyle(.caption1, weight: .semibold)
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
                    MSBadge(count: 3)
                    MSBadge(count: 42)
                    MSBadge(count: 128)
                }
                HStack {
                    ForEach(MSBadgeTone.allCases, id: \.self) { tone in
                        MSBadge(LocalizedStringKey("\(tone)".capitalized), tone: tone)
                    }
                }
            }
            .padding()
            .msBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
