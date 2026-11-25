import MoonUI
import SwiftUI

struct TextGallery: View {
    var body: some View {
        GalleryScreen(.text) {
            GallerySection("Type scale") {
                ForEach(MoonTextStyle.allCases, id: \.self) { style in
                    MoonText(verbatim: "\(style)", style: style)
                }
            }
            GallerySection("Weights") {
                MoonText("Body regular")
                MoonText("Body semibold", weight: .semibold)
                MoonText("Footnote medium", style: .footnote, weight: .medium)
            }
            GallerySection("Label colors") {
                MoonText("Label")
                MoonText("Secondary label", color: \.secondaryLabel)
                MoonText("Tertiary label", color: \.tertiaryLabel)
                MoonText("Quaternary label", color: \.quaternaryLabel)
            }
            GallerySection("Accent and status colors") {
                MoonText("Tint", color: \.tint)
                MoonText("Success", color: \.success)
                MoonText("Warning", color: \.warning)
                MoonText("Destructive", color: \.destructive)
                MoonText("Info", color: \.info)
            }
        }
    }
}
