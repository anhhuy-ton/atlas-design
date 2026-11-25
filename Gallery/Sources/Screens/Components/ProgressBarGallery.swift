import MoonUI
import SwiftUI

struct ProgressBarGallery: View {
    @State private var value = 120

    var body: some View {
        GalleryScreen(.progressBar) {
            GallerySection("Default") {
                MoonProgressBar(value: value, total: 180)
                Stepper("Value \(value)", value: $value, in: 0...180, step: 30)
            }
            GallerySection("Pass mark") {
                MoonProgressBar(value: 25, total: 30, passMark: 27, tint: \.destructive)
            }
            GallerySection("Empty") {
                MoonProgressBar(value: 0, total: 0)
            }
        }
    }
}
