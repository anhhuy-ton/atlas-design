import MoonUI
import SwiftUI

struct TextGallery: View {
    private static let roles: [(name: String, style: KeyPath<MoonTypography, MoonTextStyle>)] = [
        ("displayLarge", \.displayLarge),
        ("displayMedium", \.displayMedium),
        ("displaySmall", \.displaySmall),
        ("headlineLarge", \.headlineLarge),
        ("headlineMedium", \.headlineMedium),
        ("headlineSmall", \.headlineSmall),
        ("titleLarge", \.titleLarge),
        ("titleMedium", \.titleMedium),
        ("titleSmall", \.titleSmall),
        ("bodyLarge", \.bodyLarge),
        ("bodyMedium", \.bodyMedium),
        ("bodySmall", \.bodySmall),
        ("labelLarge", \.labelLarge),
        ("labelMedium", \.labelMedium),
        ("labelSmall", \.labelSmall)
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
                MoonText("On surface variant", color: \.onSurfaceVariant)
                MoonText("Primary", color: \.primary)
                MoonText("Error", color: \.error)
            }
        }
    }
}
