import MoonStyle
import SwiftUI

struct ProgressRingGallery: View {
    @State private var value = 18

    var body: some View {
        GalleryScreen(.progressRing) {
            GallerySection("With content") {
                MSProgressRing(value: value, total: 30) {
                    VStack(spacing: 0) {
                        Text(verbatim: "\(value)")
                            .msTextStyle(.largeTitle)
                            .monospacedDigit()
                        Text(verbatim: "/30")
                            .msTextStyle(.subheadline)
                            .msForeground(\.secondaryLabel)
                    }
                }
                .frame(height: 160)
                Stepper("Value \(value)", value: $value, in: 0...30)
            }
            GallerySection("Status tints") {
                HStack(spacing: MSSpacing.standard.large) {
                    MSProgressRing(value: 28, total: 30, tint: \.success)
                    MSProgressRing(value: 20, total: 30, tint: \.warning)
                    MSProgressRing(value: 12, total: 30, tint: \.destructive)
                }
                .frame(height: 80)
            }
        }
    }
}
