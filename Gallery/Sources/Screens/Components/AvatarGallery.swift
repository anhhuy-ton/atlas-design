import MoonUI
import SwiftUI

struct AvatarGallery: View {
    @Environment(\.moonTheme) private var theme

    var body: some View {
        GalleryScreen(.avatar) {
            GallerySection("Sizes") {
                HStack(spacing: theme.spacing.medium) {
                    ForEach(MoonAvatarSize.allCases, id: \.self) { size in
                        MoonAvatar(name: "Jane Appleseed", color: .orange, size: size)
                    }
                }
            }
            GallerySection("Colors") {
                MoonFlowLayout {
                    ForEach(MoonIconTileColor.allCases, id: \.self) { color in
                        MoonAvatar(name: "\(color)", color: color)
                    }
                }
            }
            GallerySection("Image") {
                MoonAvatar(image: Image(systemName: "person.crop.circle.fill"), name: "Profile photo", size: .large)
            }
        }
    }
}
