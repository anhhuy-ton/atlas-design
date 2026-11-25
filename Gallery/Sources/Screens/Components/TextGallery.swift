import MoonUI
import SwiftUI

struct TextGallery: View {
    private static let roles: [(name: String, style: MoonTextStyle)] = [
        ("displayLarge", .largeTitle),
        ("displayMedium", .largeTitle),
        ("displaySmall", .largeTitle),
        ("headlineLarge", .title1),
        ("headlineMedium", .title1),
        ("headlineSmall", .title2),
        ("titleLarge", .title2),
        ("titleMedium", .headline),
        ("titleSmall", .subheadline),
        ("bodyLarge", .body),
        ("bodyMedium", .subheadline),
        ("bodySmall", .footnote),
        ("labelLarge", .subheadline),
        ("labelMedium", .caption1),
        ("labelSmall", .caption2)
    ]

    var body: some View {
        GalleryScreen(.text) {
            GallerySection("Type scale") {
                ForEach(Self.roles, id: \.name) { role in
                    MoonText(verbatim: role.name, style: role.style)
                }
            }
            GallerySection("Colors") {
                MoonText("On surface")
                MoonText("On surface variant", color: \.secondaryLabel)
                MoonText("Primary", color: \.tint)
                MoonText("Error", color: \.destructive)
            }
        }
    }
}
