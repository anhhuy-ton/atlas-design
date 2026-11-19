import MoonUI
import SwiftUI

struct GalleryRootView: View {
    @State private var appearance = GalleryAppearance.system

    var body: some View {
        NavigationStack {
            ComponentListView(appearance: $appearance)
                .navigationDestination(for: GalleryComponent.self) { component in
                    ComponentScreen(component: component)
                }
        }
        .moonTheme(.oceanDepths)
        .preferredColorScheme(appearance.colorScheme)
    }
}
