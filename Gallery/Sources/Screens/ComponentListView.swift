import AtlasDesign
import SwiftUI

struct ComponentListView: View {
    @Binding var appearance: GalleryAppearance
    @Binding var theme: GalleryTheme

    var body: some View {
        List {
            Section("Foundations") {
                rows(for: GalleryComponent.foundations)
            }
            Section("Components") {
                rows(for: GalleryComponent.components)
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("AtlasDesign")
        .toolbar {
            Menu {
                Picker("Theme", selection: $theme) {
                    ForEach(GalleryTheme.allCases) { option in
                        Text(option.title).tag(option)
                    }
                }
                Picker("Appearance", selection: $appearance) {
                    ForEach(GalleryAppearance.allCases) { option in
                        Text(option.title).tag(option)
                    }
                }
            } label: {
                Label("Display options", systemImage: "paintpalette")
            }
        }
    }

    private func rows(for components: [GalleryComponent]) -> some View {
        ForEach(components) { component in
            NavigationLink(value: component) {
                ADListRow(LocalizedStringKey(component.title), systemImage: component.systemImage, tileColor: component.tileColor)
            }
        }
    }
}
