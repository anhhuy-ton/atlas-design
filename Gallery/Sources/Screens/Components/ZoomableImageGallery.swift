import MoonUI
import SwiftUI

struct ZoomableImageGallery: View {
    @State private var isZoomed = false

    var body: some View {
        GalleryScreen(.zoomableImage) {
            GallerySection("Pinch, double-tap or pan") {
                MoonZoomableImage(
                    image: Image(systemName: "car.side.fill"),
                    isZoomed: $isZoomed,
                    zoomActionLabel: Text(verbatim: "Toggle zoom")
                )
                .frame(height: 240)
                .clipped()
                Text(verbatim: isZoomed ? "Zoomed" : "Fit")
                    .moonTextStyle(.footnote)
                    .moonForeground(\.secondaryLabel)
            }
        }
    }
}
