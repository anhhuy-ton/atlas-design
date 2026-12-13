import MoonStyle
import SwiftUI

struct IconTileGallery: View {
    var body: some View {
        GalleryScreen(.iconTile) {
            GallerySection("Colors") {
                MSFlowLayout {
                    ForEach(MSIconTileColor.allCases, id: \.self) { color in
                        MSIconTile(systemName: "star.fill", color: color)
                    }
                }
            }
        }
    }
}
