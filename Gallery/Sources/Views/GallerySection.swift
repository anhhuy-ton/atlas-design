import MoonStyle
import SwiftUI

struct GallerySection<Content: View>: View {
    @Environment(\.msTheme) private var theme
    private let title: String
    private let content: Content

    init(_ title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spacing.small) {
            MSText(verbatim: title, style: .subheadline, color: \.tint)
            content
        }
    }
}
