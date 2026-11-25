import SwiftUI

public struct MoonEmptyState<Media: View>: View {
    @Environment(\.moonTheme) private var theme
    private let media: Media
    private let title: LocalizedStringKey
    private let message: LocalizedStringKey?
    private let action: MoonButtonAction?

    public init(
        title: LocalizedStringKey,
        message: LocalizedStringKey? = nil,
        action: MoonButtonAction? = nil,
        @ViewBuilder image: () -> Media
    ) {
        self.media = image()
        self.title = title
        self.message = message
        self.action = action
    }

    public var body: some View {
        VStack(spacing: theme.spacing.medium) {
            media
            VStack(spacing: theme.spacing.small) {
                MoonText(title, style: .headline)
                if let message {
                    MoonText(message, style: .subheadline, color: \.secondaryLabel)
                }
            }
            .multilineTextAlignment(.center)
            if let action {
                MoonButton(action)
                    .controlSize(.small)
            }
        }
        .padding(theme.spacing.large)
        .frame(maxWidth: .infinity)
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
                    action: MoonButtonAction("Refresh", variant: .bordered) {}
                )
                MoonEmptyState(systemImage: "magnifyingglass", title: "No results")
                MoonEmptyState(title: "All caught up", message: "Nothing left to review.") {
                    MoonIcon(systemName: "checkmark.seal.fill", scale: .large, textStyle: .title1, color: \.tint)
                }
            }
            .moonBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
