import SwiftUI

public struct ADEmptyState<Media: View>: View {
    @Environment(\.adTheme) private var theme
    private let media: Media
    private let title: LocalizedStringKey
    private let message: LocalizedStringKey?
    private let action: ADButtonAction?
    private let secondaryAction: ADButtonAction?

    public init(
        title: LocalizedStringKey,
        message: LocalizedStringKey? = nil,
        action: ADButtonAction? = nil,
        secondaryAction: ADButtonAction? = nil,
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
                ADText(title, style: .title2)
            }
        } description: {
            if let message {
                ADText(message, color: \.secondaryLabel)
            }
        } actions: {
            if let action {
                ADButton(action.title, variant: .prominent, role: action.role, action: action.handler)
            }
            if let secondaryAction {
                ADButton(secondaryAction.title, variant: .plain, role: secondaryAction.role, action: secondaryAction.handler)
            }
        }
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(ColorScheme.allCases, id: \.self) { appearance in
            VStack {
                ADEmptyState(
                    systemImage: "tray",
                    title: "No messages",
                    message: "New messages will appear here.",
                    action: ADButtonAction("Refresh") {},
                    secondaryAction: ADButtonAction("Settings") {}
                )
                ADEmptyState(systemImage: "magnifyingglass", title: "No results")
            }
            .adBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
