import MoonStyle
import SwiftUI

struct ButtonGallery: View {
    @Environment(\.msTheme) private var theme
    @State private var tapCount = 0
    @State private var isSaving = false

    var body: some View {
        GalleryScreen(.button) {
            GallerySection("Variants · tapped \(tapCount) times") {
                VStack(alignment: .leading, spacing: theme.spacing.small) {
                    ForEach(MSButtonVariant.allCases, id: \.self) { variant in
                        MSButton(LocalizedStringKey("\(variant)".capitalized), variant: variant) {
                            tapCount += 1
                        }
                    }
                }
            }
            GallerySection("Destructive role") {
                MSFlowLayout(spacing: theme.spacing.small) {
                    ForEach(MSButtonVariant.allCases, id: \.self) { variant in
                        MSButton("Delete", variant: variant, role: .destructive) { tapCount += 1 }
                    }
                }
            }
            GallerySection("Control sizes") {
                MSFlowLayout(spacing: theme.spacing.small) {
                    MSButton("Small", variant: .bordered) { tapCount += 1 }
                        .controlSize(.small)
                    MSButton("Regular", variant: .bordered) { tapCount += 1 }
                    MSButton("Large", variant: .bordered) { tapCount += 1 }
                        .controlSize(.large)
                }
            }
            GallerySection("With icon") {
                MSFlowLayout(spacing: theme.spacing.small) {
                    MSButton("Add item", systemImage: "plus") { tapCount += 1 }
                    MSButton("Share", systemImage: "square.and.arrow.up", variant: .bordered) { tapCount += 1 }
                }
            }
            GallerySection("Icon only") {
                MSFlowLayout(spacing: theme.spacing.small) {
                    MSButton(systemImage: "gearshape", accessibilityLabel: "Settings", variant: .bordered) { tapCount += 1 }
                        .controlSize(.small)
                    MSButton(systemImage: "gearshape", accessibilityLabel: "Settings", variant: .bordered) { tapCount += 1 }
                    MSButton(systemImage: "plus", accessibilityLabel: "Add") { tapCount += 1 }
                    MSButton(systemImage: "trash", accessibilityLabel: "Delete", variant: .plain, role: .destructive) { tapCount += 1 }
                }
            }
            GallerySection("Loading") {
                MSButton(isSaving ? "Saving" : "Save", isLoading: isSaving) {
                    isSaving = true
                    Task {
                        try? await Task.sleep(for: .seconds(2))
                        isSaving = false
                    }
                }
            }
            GallerySection("Full width") {
                MSButton("Continue", isFullWidth: true) { tapCount += 1 }
                    .controlSize(.large)
            }
            GallerySection("Disabled") {
                MSFlowLayout(spacing: theme.spacing.small) {
                    ForEach(MSButtonVariant.allCases, id: \.self) { variant in
                        MSButton(LocalizedStringKey("\(variant)".capitalized), variant: variant) {}
                            .disabled(true)
                    }
                }
            }
            GallerySection("Button style on a plain Button") {
                Button("Bordered style") { tapCount += 1 }
                    .buttonStyle(.ms(.bordered))
                    .controlSize(.small)
            }
        }
    }
}
