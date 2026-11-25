import MoonUI
import SwiftUI

struct GalleryScreen<Content: View>: View {
    @Environment(\.moonTheme) private var theme
    private let component: GalleryComponent
    private let content: Content

    init(_ component: GalleryComponent, @ViewBuilder content: () -> Content) {
        self.component = component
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
        .moonBackground(\.groupedBackground)
        .navigationTitle(component.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
