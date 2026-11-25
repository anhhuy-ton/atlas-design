import MoonUI
import SwiftUI

struct IconTileGallery: View {
    var body: some View {
        GalleryScreen(.iconTile) {
            GallerySection("Colors") {
                MoonFlowLayout {
                    ForEach(MoonIconTileColor.allCases, id: \.self) { color in
                        MoonIconTile(systemName: "star.fill", color: color)
                    }
                }
            }
        }
    }
}
