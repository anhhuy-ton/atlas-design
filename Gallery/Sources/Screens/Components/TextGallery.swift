import MoonStyle
import SwiftUI

struct TextGallery: View {
    var body: some View {
        GalleryScreen(.text) {
            GallerySection("Type scale") {
                ForEach(MSTextStyle.allCases, id: \.self) { style in
                    MSText(verbatim: "\(style)", style: style)
                }
            }
            GallerySection("Weights") {
                MSText("Body regular")
                MSText("Body semibold", weight: .semibold)
                MSText("Footnote medium", style: .footnote, weight: .medium)
            }
            GallerySection("Label colors") {
                MSText("Label")
                MSText("Secondary label", color: \.secondaryLabel)
                MSText("Tertiary label", color: \.tertiaryLabel)
                MSText("Quaternary label", color: \.quaternaryLabel)
            }
            GallerySection("Accent and status colors") {
                MSText("Tint", color: \.tint)
                MSText("Success", color: \.success)
                MSText("Warning", color: \.warning)
                MSText("Destructive", color: \.destructive)
                MSText("Info", color: \.info)
            }
        }
    }
}
