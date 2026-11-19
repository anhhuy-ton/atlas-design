import MoonUI
import SwiftUI

struct SpinnerGallery: View {
    @Environment(\.moonTheme) private var theme

    var body: some View {
        GallerySection("Sizes") {
            HStack(spacing: theme.spacing.large) {
                ForEach(MoonSpinnerSize.allCases, id: \.self) { size in
                    MoonSpinner(size: size)
                }
            }
        }
        GallerySection("Colors") {
            HStack(spacing: theme.spacing.large) {
                MoonSpinner(size: .small, color: \.secondary)
                MoonSpinner(size: .small, color: \.tertiary)
                MoonSpinner(size: .small, color: \.error)
            }
        }
    }
}
