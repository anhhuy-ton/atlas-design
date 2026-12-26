import AtlasDesign
import SwiftUI

struct GallerySection<Content: View>: View {
    @Environment(\.adTheme) private var theme
    private let title: String
    private let content: Content

    init(_ title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spacing.small) {
            ADText(verbatim: title, style: .subheadline, color: \.tint)
            content
        }
    }
}
