import MoonUI
import SwiftUI

struct ButtonGallery: View {
    @Environment(\.moonTheme) private var theme
    @State private var tapCount = 0

    var body: some View {
        GalleryScreen(.button) {
            GallerySection("Variants · tapped \(tapCount) times") {
                VStack(alignment: .leading, spacing: theme.spacing.small) {
                    ForEach(MoonButtonVariant.allCases, id: \.self) { variant in
                        MoonButton(LocalizedStringKey("\(variant)".capitalized), variant: variant) {
                            tapCount += 1
                        }
                    }
                }
            }
            GallerySection("Sizes") {
                HStack(spacing: theme.spacing.small) {
                    ForEach(MoonButtonSize.allCases, id: \.self) { size in
                        MoonButton(LocalizedStringKey("\(size)".capitalized), variant: .outlined, size: size) {
                            tapCount += 1
                        }
                    }
                }
            }
            GallerySection("With icon") {
                HStack(spacing: theme.spacing.small) {
                    MoonButton("Add item", systemImage: "plus") { tapCount += 1 }
                    MoonButton("Share", systemImage: "square.and.arrow.up", variant: .outlined) { tapCount += 1 }
                }
            }
            GallerySection("Icon only") {
                HStack(spacing: theme.spacing.small) {
                    ForEach(MoonButtonSize.allCases, id: \.self) { size in
                        MoonButton(systemImage: "gearshape", accessibilityLabel: "Settings", variant: .outlined, size: size) {
                            tapCount += 1
                        }
                    }
                    MoonButton(systemImage: "plus", accessibilityLabel: "Add") { tapCount += 1 }
                    MoonButton(systemImage: "trash", accessibilityLabel: "Delete", variant: .text) { tapCount += 1 }
                }
            }
            GallerySection("Disabled") {
                VStack(alignment: .leading, spacing: theme.spacing.small) {
                    ForEach(MoonButtonVariant.allCases, id: \.self) { variant in
                        MoonButton(LocalizedStringKey("\(variant)".capitalized), variant: variant) {}
                            .disabled(true)
                    }
                }
            }
            GallerySection("Button style on a plain Button") {
                Button("Outlined style") { tapCount += 1 }
                    .buttonStyle(.moon(.outlined, size: .small))
            }
        }
    }
}
