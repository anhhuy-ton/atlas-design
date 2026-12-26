import AtlasDesign
import SwiftUI

struct GalleryRootView: View {
    @State private var appearance = GalleryAppearance.system
    @State private var theme = GalleryTheme.oceanDepths

    var body: some View {
        NavigationStack {
            ComponentListView(appearance: $appearance, theme: $theme)
                .navigationDestination(for: GalleryComponent.self) { component in
                    ComponentScreen(component: component)
                }
        }
        .adTheme(theme.theme)
        .preferredColorScheme(appearance.colorScheme)
    }
}
