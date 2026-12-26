import AtlasDesign
import SwiftUI

struct CoordinatorGallery: View {
    @State private var isFlowPresented = false

    var body: some View {
        GalleryScreen(.coordinator) {
            GallerySection("Demo flow") {
                ADText("Push and pop screens, present a sheet, and start a child flow that finishes on its own.", style: .subheadline, color: \.secondaryLabel)
                ADButton("Open demo flow", systemImage: "arrow.triangle.branch", variant: .bordered) {
                    isFlowPresented = true
                }
            }
        }
        .fullScreenCover(isPresented: $isFlowPresented) {
            CoordinatorDemoFlow {
                isFlowPresented = false
            }
        }
    }
}
