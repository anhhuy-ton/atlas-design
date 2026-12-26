import AtlasDesign
import SwiftUI

struct ButtonGallery: View {
    @Environment(\.adTheme) private var theme
    @State private var tapCount = 0
    @State private var isSaving = false

    var body: some View {
        GalleryScreen(.button) {
            GallerySection("Variants · tapped \(tapCount) times") {
                VStack(alignment: .leading, spacing: theme.spacing.small) {
                    ForEach(ADButtonVariant.allCases, id: \.self) { variant in
                        ADButton(LocalizedStringKey("\(variant)".capitalized), variant: variant) {
                            tapCount += 1
                        }
                    }
                }
            }
            GallerySection("Destructive role") {
                ADFlowLayout(spacing: theme.spacing.small) {
                    ForEach(ADButtonVariant.allCases, id: \.self) { variant in
                        ADButton("Delete", variant: variant, role: .destructive) { tapCount += 1 }
                    }
                }
            }
            GallerySection("Control sizes") {
                ADFlowLayout(spacing: theme.spacing.small) {
                    ADButton("Small", variant: .bordered) { tapCount += 1 }
                        .controlSize(.small)
                    ADButton("Regular", variant: .bordered) { tapCount += 1 }
                    ADButton("Large", variant: .bordered) { tapCount += 1 }
                        .controlSize(.large)
                }
            }
            GallerySection("With icon") {
                ADFlowLayout(spacing: theme.spacing.small) {
                    ADButton("Add item", systemImage: "plus") { tapCount += 1 }
                    ADButton("Share", systemImage: "square.and.arrow.up", variant: .bordered) { tapCount += 1 }
                }
            }
            GallerySection("Icon only") {
                ADFlowLayout(spacing: theme.spacing.small) {
                    ADButton(systemImage: "gearshape", accessibilityLabel: "Settings", variant: .bordered) { tapCount += 1 }
                        .controlSize(.small)
                    ADButton(systemImage: "gearshape", accessibilityLabel: "Settings", variant: .bordered) { tapCount += 1 }
                    ADButton(systemImage: "plus", accessibilityLabel: "Add") { tapCount += 1 }
                    ADButton(systemImage: "trash", accessibilityLabel: "Delete", variant: .plain, role: .destructive) { tapCount += 1 }
                }
            }
            GallerySection("Loading") {
                ADButton(isSaving ? "Saving" : "Save", isLoading: isSaving) {
                    isSaving = true
                    Task {
                        try? await Task.sleep(for: .seconds(2))
                        isSaving = false
                    }
                }
            }
            GallerySection("Full width") {
                ADButton("Continue", isFullWidth: true) { tapCount += 1 }
                    .controlSize(.large)
            }
            GallerySection("Disabled") {
                ADFlowLayout(spacing: theme.spacing.small) {
                    ForEach(ADButtonVariant.allCases, id: \.self) { variant in
                        ADButton(LocalizedStringKey("\(variant)".capitalized), variant: variant) {}
                            .disabled(true)
                    }
                }
            }
            GallerySection("Button style on a plain Button") {
                Button("Bordered style") { tapCount += 1 }
                    .buttonStyle(.ad(.bordered))
                    .controlSize(.small)
            }
        }
    }
}
