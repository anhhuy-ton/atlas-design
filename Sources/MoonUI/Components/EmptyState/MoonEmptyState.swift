import SwiftUI

public struct MoonEmptyState: View {
    @Environment(\.moonTheme) private var theme
    private let systemImage: String
    private let title: LocalizedStringKey
    private let message: LocalizedStringKey?
    private let action: MoonEmptyStateAction?

    public init(
        systemImage: String,
        title: LocalizedStringKey,
        message: LocalizedStringKey? = nil,
        action: MoonEmptyStateAction? = nil
    ) {
        self.systemImage = systemImage
        self.title = title
        self.message = message
        self.action = action
    }

    public var body: some View {
        VStack(spacing: theme.spacing.large) {
            MoonIcon(systemName: systemImage, size: .large)
            VStack(spacing: theme.spacing.small) {
                MoonText(title, style: \.titleLarge)
                if let message {
                    MoonText(message, style: \.bodyMedium, color: \.onSurfaceVariant)
                }
            }
            .multilineTextAlignment(.center)
            if let action {
                MoonButton(action.title, variant: action.variant, action: action.handler)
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
                    action: MoonEmptyStateAction("Refresh", variant: .tonal) {}
                )
                MoonEmptyState(systemImage: "magnifyingglass", title: "No results")
            }
            .moonBackground(\.surface)
            .environment(\.colorScheme, appearance)
        }
    }
}
