import SwiftUI

public struct MoonBanner: View {
    @Environment(\.moonTheme) private var theme
    @Environment(\.moonColors) private var colors
    private let title: LocalizedStringKey?
    private let message: LocalizedStringKey
    private let tone: MoonBannerTone
    private let systemImage: String?
    private let action: MoonButtonAction?
    private let onDismiss: (() -> Void)?

    public init(
        _ message: LocalizedStringKey,
        title: LocalizedStringKey? = nil,
        tone: MoonBannerTone = .info,
        systemImage: String? = nil,
        action: MoonButtonAction? = nil,
        onDismiss: (() -> Void)? = nil
    ) {
        self.title = title
        self.message = message
        self.tone = tone
        self.systemImage = systemImage
        self.action = action
        self.onDismiss = onDismiss
    }

    public var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: theme.spacing.small + theme.spacing.extraSmall) {
            MoonIcon(systemName: systemImage ?? tone.defaultSystemImage, textStyle: .body, color: tone.symbolColor)
            VStack(alignment: .leading, spacing: theme.spacing.small) {
                VStack(alignment: .leading, spacing: 0) {
                    if let title {
                        MoonText(title, style: .subheadline, weight: .semibold)
                    }
                    MoonText(message, style: .subheadline)
                }
                if let action {
                    MoonButton(action.title, variant: .bordered, role: action.role, action: action.handler)
                        .controlSize(.small)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            if let onDismiss {
                Button(action: onDismiss) {
                    MoonIcon(systemName: "xmark", textStyle: .footnote, color: \.secondaryLabel, accessibilityLabel: "Dismiss")
                        .frame(width: MoonButtonMetrics.minimumHitHeight, height: MoonButtonMetrics.minimumHitHeight)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .padding(-theme.spacing.small - theme.spacing.extraSmall)
            }
        }
        .padding(theme.spacing.medium)
        .background(
            RoundedRectangle(cornerRadius: theme.shapes.medium, style: .continuous)
                .fill(tone.backgroundColor(in: colors))
        )
        .accessibilityElement(children: .contain)
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(ColorScheme.allCases, id: \.self) { appearance in
            VStack(spacing: 12) {
                MoonBanner("Sync is paused while on cellular.", title: "Sync paused", tone: .warning, action: MoonButtonAction("Resume") {}, onDismiss: {})
                MoonBanner("Your backup finished.", tone: .success)
                MoonBanner("Try the new weekly review.", tone: .tint, onDismiss: {})
            }
            .padding()
            .moonBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
