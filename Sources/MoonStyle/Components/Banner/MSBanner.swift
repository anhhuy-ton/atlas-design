import SwiftUI

public struct MSBanner: View {
    @Environment(\.msTheme) private var theme
    @Environment(\.msColors) private var colors
    private let title: LocalizedStringKey?
    private let message: LocalizedStringKey
    private let tone: MSBannerTone
    private let systemImage: String?
    private let action: MSButtonAction?
    private let onDismiss: (() -> Void)?

    public init(
        _ message: LocalizedStringKey,
        title: LocalizedStringKey? = nil,
        tone: MSBannerTone = .info,
        systemImage: String? = nil,
        action: MSButtonAction? = nil,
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
            MSIcon(systemName: systemImage ?? tone.defaultSystemImage, textStyle: .body, color: tone.symbolColor)
            VStack(alignment: .leading, spacing: theme.spacing.small) {
                VStack(alignment: .leading, spacing: 0) {
                    if let title {
                        MSText(title, style: .subheadline, weight: .semibold)
                    }
                    MSText(message, style: .subheadline)
                }
                if let action {
                    MSButton(action.title, variant: .bordered, role: action.role, action: action.handler)
                        .controlSize(.small)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            if let onDismiss {
                Button(action: onDismiss) {
                    MSIcon(systemName: "xmark", textStyle: .footnote, color: \.secondaryLabel, accessibilityLabel: "Dismiss")
                        .frame(width: MSButtonMetrics.minimumHitHeight, height: MSButtonMetrics.minimumHitHeight)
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
                MSBanner("Sync is paused while on cellular.", title: "Sync paused", tone: .warning, action: MSButtonAction("Resume") {}, onDismiss: {})
                MSBanner("Your backup finished.", tone: .success)
                MSBanner("Try the new weekly review.", tone: .tint, onDismiss: {})
            }
            .padding()
            .msBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
