import MoonUI
import SwiftUI

struct ProgressRingGallery: View {
    @State private var value = 18

    var body: some View {
        GalleryScreen(.progressRing) {
            GallerySection("With content") {
                MoonProgressRing(value: value, total: 30) {
                    VStack(spacing: 0) {
                        Text(verbatim: "\(value)")
                            .moonTextStyle(.largeTitle)
                            .monospacedDigit()
                        Text(verbatim: "/30")
                            .moonTextStyle(.subheadline)
                            .moonForeground(\.secondaryLabel)
                    }
                }
                .frame(height: 160)
                Stepper("Value \(value)", value: $value, in: 0...30)
            }
            GallerySection("Status tints") {
                HStack(spacing: MoonSpacing.standard.large) {
                    MoonProgressRing(value: 28, total: 30, tint: \.success)
                    MoonProgressRing(value: 20, total: 30, tint: \.warning)
                    MoonProgressRing(value: 12, total: 30, tint: \.destructive)
                }
                .frame(height: 80)
            }
        }
    }
}
