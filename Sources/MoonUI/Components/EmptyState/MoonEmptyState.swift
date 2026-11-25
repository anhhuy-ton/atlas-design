import SwiftUI

public struct MoonEmptyState<Media: View>: View {
    @Environment(\.moonTheme) private var theme
    private let media: Media
    private let title: LocalizedStringKey
    private let message: LocalizedStringKey?
    private let action: MoonButtonAction?
    private let secondaryAction: MoonButtonAction?

    public init(
        title: LocalizedStringKey,
        message: LocalizedStringKey? = nil,
        action: MoonButtonAction? = nil,
        secondaryAction: MoonButtonAction? = nil,
        @ViewBuilder image: () -> Media
    ) {
        self.media = image()
        self.title = title
        self.message = message
        self.action = action
        self.secondaryAction = secondaryAction
    }

    public var body: some View {
        ContentUnavailableView {
            VStack(spacing: theme.spacing.medium) {
                media
                MoonText(title, style: .title2)
            }
        } description: {
            if let message {
                MoonText(message, color: \.secondaryLabel)
            }
        } actions: {
            if let action {
                MoonButton(action.title, variant: .prominent, role: action.role, action: action.handler)
            }
            if let secondaryAction {
                MoonButton(secondaryAction.title, variant: .plain, role: secondaryAction.role, action: secondaryAction.handler)
            }
        }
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
                    action: MoonButtonAction("Refresh") {},
                    secondaryAction: MoonButtonAction("Settings") {}
                )
                MoonEmptyState(systemImage: "magnifyingglass", title: "No results")
            }
            .moonBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
