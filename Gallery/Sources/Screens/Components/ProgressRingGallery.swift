import AtlasDesign
import SwiftUI

struct ProgressRingGallery: View {
    @State private var value = 18

    var body: some View {
        GalleryScreen(.progressRing) {
            GallerySection("With content") {
                ADProgressRing(value: value, total: 30) {
                    VStack(spacing: 0) {
                        Text(verbatim: "\(value)")
                            .adTextStyle(.largeTitle)
                            .monospacedDigit()
                        Text(verbatim: "/30")
                            .adTextStyle(.subheadline)
                            .adForeground(\.secondaryLabel)
                    }
                }
                .frame(height: 160)
                Stepper("Value \(value)", value: $value, in: 0...30)
            }
            GallerySection("Status tints") {
                HStack(spacing: ADSpacing.standard.large) {
                    ADProgressRing(value: 28, total: 30, tint: \.success)
                    ADProgressRing(value: 20, total: 30, tint: \.warning)
                    ADProgressRing(value: 12, total: 30, tint: \.destructive)
                }
                .frame(height: 80)
            }
        }
    }
}
