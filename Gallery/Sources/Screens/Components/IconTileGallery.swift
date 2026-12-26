import AtlasDesign
import SwiftUI

struct IconTileGallery: View {
    var body: some View {
        GalleryScreen(.iconTile) {
            GallerySection("Colors") {
                ADFlowLayout {
                    ForEach(ADIconTileColor.allCases, id: \.self) { color in
                        ADIconTile(systemName: "star.fill", color: color)
                    }
                }
            }
        }
    }
}
