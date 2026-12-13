import MoonStyle
import SwiftUI

struct AvatarGallery: View {
    @Environment(\.msTheme) private var theme

    var body: some View {
        GalleryScreen(.avatar) {
            GallerySection("Sizes") {
                HStack(spacing: theme.spacing.medium) {
                    ForEach(MSAvatarSize.allCases, id: \.self) { size in
                        MSAvatar(name: "Jane Appleseed", color: .orange, size: size)
                    }
                }
            }
            GallerySection("Colors") {
                MSFlowLayout {
                    ForEach(MSIconTileColor.allCases, id: \.self) { color in
                        MSAvatar(name: "\(color)", color: color)
                    }
                }
            }
            GallerySection("Image") {
                MSAvatar(image: Image(systemName: "person.crop.circle.fill"), name: "Profile photo", size: .large)
            }
        }
    }
}
