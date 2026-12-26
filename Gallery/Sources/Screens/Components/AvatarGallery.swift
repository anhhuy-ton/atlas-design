import AtlasDesign
import SwiftUI

struct AvatarGallery: View {
    @Environment(\.adTheme) private var theme

    var body: some View {
        GalleryScreen(.avatar) {
            GallerySection("Sizes") {
                HStack(spacing: theme.spacing.medium) {
                    ForEach(ADAvatarSize.allCases, id: \.self) { size in
                        ADAvatar(name: "Jane Appleseed", color: .orange, size: size)
                    }
                }
            }
            GallerySection("Colors") {
                ADFlowLayout {
                    ForEach(ADIconTileColor.allCases, id: \.self) { color in
                        ADAvatar(name: "\(color)", color: color)
                    }
                }
            }
            GallerySection("Image") {
                ADAvatar(image: Image(systemName: "person.crop.circle.fill"), name: "Profile photo", size: .large)
            }
        }
    }
}
