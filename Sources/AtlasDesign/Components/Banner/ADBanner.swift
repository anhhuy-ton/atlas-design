import SwiftUI

public struct ADBanner: View {
    @Environment(\.adTheme) private var theme
    @Environment(\.adColors) private var colors
    private let title: LocalizedStringKey?
    private let message: LocalizedStringKey
    private let tone: ADBannerTone
    private let systemImage: String?
    private let action: ADButtonAction?
    private let onDismiss: (() -> Void)?

    public init(
        _ message: LocalizedStringKey,
        title: LocalizedStringKey? = nil,
        tone: ADBannerTone = .info,
        systemImage: String? = nil,
        action: ADButtonAction? = nil,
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
            ADIcon(systemName: systemImage ?? tone.defaultSystemImage, textStyle: .body, color: tone.symbolColor)
            VStack(alignment: .leading, spacing: theme.spacing.small) {
                VStack(alignment: .leading, spacing: 0) {
                    if let title {
                        ADText(title, style: .subheadline, weight: .semibold)
                    }
                    ADText(message, style: .subheadline)
                }
                if let action {
                    ADButton(action.title, variant: .bordered, role: action.role, action: action.handler)
                        .controlSize(.small)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            if let onDismiss {
                Button(action: onDismiss) {
                    ADIcon(systemName: "xmark", textStyle: .footnote, color: \.secondaryLabel, accessibilityLabel: "Dismiss")
                        .frame(width: ADButtonMetrics.minimumHitHeight, height: ADButtonMetrics.minimumHitHeight)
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
                ADBanner("Sync is paused while on cellular.", title: "Sync paused", tone: .warning, action: ADButtonAction("Resume") {}, onDismiss: {})
                ADBanner("Your backup finished.", tone: .success)
                ADBanner("Try the new weekly review.", tone: .tint, onDismiss: {})
            }
            .padding()
            .adBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
