import SwiftUI

public struct MSEmptyState<Media: View>: View {
    @Environment(\.msTheme) private var theme
    private let media: Media
    private let title: LocalizedStringKey
    private let message: LocalizedStringKey?
    private let action: MSButtonAction?
    private let secondaryAction: MSButtonAction?

    public init(
        title: LocalizedStringKey,
        message: LocalizedStringKey? = nil,
        action: MSButtonAction? = nil,
        secondaryAction: MSButtonAction? = nil,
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
                MSText(title, style: .title2)
            }
        } description: {
            if let message {
                MSText(message, color: \.secondaryLabel)
            }
        } actions: {
            if let action {
                MSButton(action.title, variant: .prominent, role: action.role, action: action.handler)
            }
            if let secondaryAction {
                MSButton(secondaryAction.title, variant: .plain, role: secondaryAction.role, action: secondaryAction.handler)
            }
        }
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(ColorScheme.allCases, id: \.self) { appearance in
            VStack {
                MSEmptyState(
                    systemImage: "tray",
                    title: "No messages",
                    message: "New messages will appear here.",
                    action: MSButtonAction("Refresh") {},
                    secondaryAction: MSButtonAction("Settings") {}
                )
                MSEmptyState(systemImage: "magnifyingglass", title: "No results")
            }
            .msBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
