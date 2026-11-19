import MoonUI
import SwiftUI

struct ComponentListView: View {
    @Binding var appearance: GalleryAppearance

    var body: some View {
        List(GalleryComponent.allCases) { component in
            NavigationLink(value: component) {
                HStack {
                    MoonIcon(systemName: component.systemImage, color: \.primary)
                    MoonText(verbatim: component.title)
                }
            }
        }
        .navigationTitle("MoonUI")
        .toolbar {
            Picker("Appearance", selection: $appearance) {
                ForEach(GalleryAppearance.allCases) { option in
                    Text(option.title).tag(option)
                }
            }
            .pickerStyle(.menu)
        }
    }
}
