import SwiftUI

struct MoonBottomSheetContainer<Content: View>: View {
    @Environment(\.moonTheme) private var theme
    @State private var contentHeight: CGFloat?
    private let title: LocalizedStringKey?
    private let message: LocalizedStringKey?
    private let content: Content

    init(title: LocalizedStringKey?, message: LocalizedStringKey?, @ViewBuilder content: () -> Content) {
        self.title = title
        self.message = message
        self.content = content()
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: theme.spacing.medium) {
                header
                content
            }
            .padding(theme.spacing.large)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background { heightReader }
        }
        .scrollBounceBehavior(.basedOnSize)
        .presentationDetents(detents)
        .presentationDragIndicator(.visible)
        .presentationCornerRadius(theme.shapes.extraLarge)
    }

    @ViewBuilder
    private var header: some View {
        if title != nil || message != nil {
            VStack(alignment: .leading, spacing: theme.spacing.extraSmall) {
                if let title {
                    MoonText(title, style: .title3)
                }
                if let message {
                    MoonText(message, style: .subheadline, color: \.secondaryLabel)
                }
            }
        }
    }

    private var heightReader: some View {
        GeometryReader { proxy in
            Color.clear
                .onAppear { contentHeight = proxy.size.height }
                .onChange(of: proxy.size.height) { _, height in contentHeight = height }
        }
    }

    private var detents: Set<PresentationDetent> {
        guard let contentHeight else { return [.medium] }
        return [.height(contentHeight)]
    }
}
