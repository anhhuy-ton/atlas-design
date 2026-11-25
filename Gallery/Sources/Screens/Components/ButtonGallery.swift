import MoonUI
import SwiftUI

struct ButtonGallery: View {
    @Environment(\.moonTheme) private var theme
    @State private var tapCount = 0
    @State private var isSaving = false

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
            GallerySection("Destructive role") {
                MoonFlowLayout(spacing: theme.spacing.small) {
                    ForEach(MoonButtonVariant.allCases, id: \.self) { variant in
                        MoonButton("Delete", variant: variant, role: .destructive) { tapCount += 1 }
                    }
                }
            }
            GallerySection("Control sizes") {
                MoonFlowLayout(spacing: theme.spacing.small) {
                    MoonButton("Small", variant: .bordered) { tapCount += 1 }
                        .controlSize(.small)
                    MoonButton("Regular", variant: .bordered) { tapCount += 1 }
                    MoonButton("Large", variant: .bordered) { tapCount += 1 }
                        .controlSize(.large)
                }
            }
            GallerySection("With icon") {
                MoonFlowLayout(spacing: theme.spacing.small) {
                    MoonButton("Add item", systemImage: "plus") { tapCount += 1 }
                    MoonButton("Share", systemImage: "square.and.arrow.up", variant: .bordered) { tapCount += 1 }
                }
            }
            GallerySection("Icon only") {
                MoonFlowLayout(spacing: theme.spacing.small) {
                    MoonButton(systemImage: "gearshape", accessibilityLabel: "Settings", variant: .bordered) { tapCount += 1 }
                        .controlSize(.small)
                    MoonButton(systemImage: "gearshape", accessibilityLabel: "Settings", variant: .bordered) { tapCount += 1 }
                    MoonButton(systemImage: "plus", accessibilityLabel: "Add") { tapCount += 1 }
                    MoonButton(systemImage: "trash", accessibilityLabel: "Delete", variant: .plain, role: .destructive) { tapCount += 1 }
                }
            }
            GallerySection("Loading") {
                MoonButton(isSaving ? "Saving" : "Save", isLoading: isSaving) {
                    isSaving = true
                    Task {
                        try? await Task.sleep(for: .seconds(2))
                        isSaving = false
                    }
                }
            }
            GallerySection("Full width") {
                MoonButton("Continue", isFullWidth: true) { tapCount += 1 }
                    .controlSize(.large)
            }
            GallerySection("Disabled") {
                MoonFlowLayout(spacing: theme.spacing.small) {
                    ForEach(MoonButtonVariant.allCases, id: \.self) { variant in
                        MoonButton(LocalizedStringKey("\(variant)".capitalized), variant: variant) {}
                            .disabled(true)
                    }
                }
            }
            GallerySection("Button style on a plain Button") {
                Button("Bordered style") { tapCount += 1 }
                    .buttonStyle(.moon(.bordered))
                    .controlSize(.small)
            }
        }
    }
}
