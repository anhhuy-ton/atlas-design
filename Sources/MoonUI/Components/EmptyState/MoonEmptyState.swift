import SwiftUI

public struct MoonEmptyState: View {
    private static let baseMediaSize: CGFloat = 40

    @Environment(\.moonTheme) private var theme
    @Environment(\.moonColorScheme) private var colors
    @ScaledMetric private var mediaSize = MoonEmptyState.baseMediaSize
    private let systemImage: String
    private let title: LocalizedStringKey
    private let message: LocalizedStringKey?
    private let action: MoonButtonAction?

    public init(
        systemImage: String,
        title: LocalizedStringKey,
        message: LocalizedStringKey? = nil,
        action: MoonButtonAction? = nil
    ) {
        self.systemImage = systemImage
        self.title = title
        self.message = message
        self.action = action
    }

    public var body: some View {
        VStack(spacing: theme.spacing.medium) {
            media
            VStack(spacing: theme.spacing.small) {
                MoonText(title, style: \.titleMedium)
                if let message {
                    MoonText(message, style: \.bodyMedium, color: \.onSurfaceVariant)
                }
            }
            .multilineTextAlignment(.center)
            if let action {
                MoonButton(action, size: .small)
            }
        }
        .padding(theme.spacing.large)
        .frame(maxWidth: .infinity)
    }

    private var media: some View {
        MoonIcon(systemName: systemImage, size: .large, color: \.onSurface)
            .frame(width: mediaSize, height: mediaSize)
            .background(
                RoundedRectangle(cornerRadius: theme.shapes.small)
                    .fill(colors.surfaceContainerHighest)
            )
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(ColorScheme.allCases, id: \.self) { appearance in
            VStack {
                MoonEmptyState(
                    systemImage: "tray",
                    title: "No messages",
                    message: "New messages will appear here.",
                    action: MoonButtonAction("Refresh", variant: .outlined) {}
                )
                MoonEmptyState(systemImage: "magnifyingglass", title: "No results")
            }
            .moonBackground(\.surface)
            .environment(\.colorScheme, appearance)
        }
    }
}
