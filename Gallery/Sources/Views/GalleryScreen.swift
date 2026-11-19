import MoonUI
import SwiftUI

struct GalleryScreen<Content: View>: View {
    @Environment(\.moonTheme) private var theme
    private let title: String
    private let content: Content

    init(title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: theme.spacing.extraLarge) {
                content
            }
            .padding(theme.spacing.medium)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .moonBackground(\.surface)
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
