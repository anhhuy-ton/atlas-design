import MoonUI
import SwiftUI

struct ChipGallery: View {
    private static let filters: [(title: LocalizedStringKey, systemImage: String?)] = [
        ("Today", "sun.max"),
        ("Upcoming", "calendar"),
        ("Flagged", "flag"),
        ("Work", nil),
        ("Personal", nil),
        ("Errands", nil)
    ]

    @State private var selected: Set<Int> = [0]

    var body: some View {
        GalleryScreen(.chip) {
            GallerySection("Multiple selection · \(selected.count) selected") {
                MoonFlowLayout {
                    ForEach(Self.filters.indices, id: \.self) { index in
                        MoonChip(Self.filters[index].title, systemImage: Self.filters[index].systemImage, isSelected: selected.contains(index)) {
                            toggle(index)
                        }
                    }
                }
            }
            GallerySection("Disabled") {
                MoonFlowLayout {
                    MoonChip("Archived") {}
                    MoonChip("Shared", isSelected: true) {}
                }
                .disabled(true)
            }
        }
    }

    private func toggle(_ index: Int) {
        if selected.contains(index) {
            selected.remove(index)
        } else {
            selected.insert(index)
        }
    }
}
