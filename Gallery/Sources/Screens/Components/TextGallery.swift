import AtlasDesign
import SwiftUI

struct TextGallery: View {
    var body: some View {
        GalleryScreen(.text) {
            GallerySection("Type scale") {
                ForEach(ADTextStyle.allCases, id: \.self) { style in
                    ADText(verbatim: "\(style)", style: style)
                }
            }
            GallerySection("Weights") {
                ADText("Body regular")
                ADText("Body semibold", weight: .semibold)
                ADText("Footnote medium", style: .footnote, weight: .medium)
            }
            GallerySection("Label colors") {
                ADText("Label")
                ADText("Secondary label", color: \.secondaryLabel)
                ADText("Tertiary label", color: \.tertiaryLabel)
                ADText("Quaternary label", color: \.quaternaryLabel)
            }
            GallerySection("Accent and status colors") {
                ADText("Tint", color: \.tint)
                ADText("Success", color: \.success)
                ADText("Warning", color: \.warning)
                ADText("Destructive", color: \.destructive)
                ADText("Info", color: \.info)
            }
        }
    }
}
