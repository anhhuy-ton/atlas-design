import AtlasDesign

enum GalleryComponent: String, CaseIterable, Identifiable, Hashable {
    case tokens
    case nativeControls
    case text
    case icon
    case iconTile
    case button
    case textField
    case card
    case choiceRow
    case listRow
    case avatar
    case chip
    case badge
    case banner
    case placeholder
    case emptyState
    case toast
    case dialog
    case bottomSheet
    case progressBar
    case progressRing
    case flowLayout
    case zoomableImage
    case coordinator

    var id: Self { self }

    static var foundations: [GalleryComponent] {
        [.tokens, .nativeControls]
    }

    static var components: [GalleryComponent] {
        allCases.filter { !foundations.contains($0) }
    }

    var title: String {
        switch self {
        case .tokens: "Tokens"
        case .nativeControls: "Native Controls"
        case .text: "Text"
        case .icon: "Icon"
        case .iconTile: "Icon Tile"
        case .button: "Button"
        case .textField: "Text Field"
        case .card: "Card"
        case .choiceRow: "Choice Row"
        case .listRow: "List Row"
        case .avatar: "Avatar"
        case .chip: "Chip"
        case .badge: "Badge"
        case .banner: "Banner"
        case .placeholder: "Placeholder"
        case .emptyState: "Empty State"
        case .toast: "Toast"
        case .dialog: "Dialog"
        case .bottomSheet: "Bottom Sheet"
        case .progressBar: "Progress Bar"
        case .progressRing: "Progress Ring"
        case .flowLayout: "Flow Layout"
        case .zoomableImage: "Zoomable Image"
        case .coordinator: "Coordinator"
        }
    }

    var systemImage: String {
        switch self {
        case .tokens: "swatchpalette.fill"
        case .nativeControls: "switch.2"
        case .text: "textformat"
        case .icon: "star.fill"
        case .iconTile: "app.fill"
        case .button: "hand.tap.fill"
        case .textField: "character.cursor.ibeam"
        case .card: "rectangle.fill"
        case .choiceRow: "list.bullet.circle.fill"
        case .listRow: "list.bullet"
        case .avatar: "person.crop.circle.fill"
        case .chip: "capsule.fill"
        case .badge: "app.badge.fill"
        case .banner: "info.circle.fill"
        case .placeholder: "rectangle.dashed"
        case .emptyState: "tray.fill"
        case .toast: "text.bubble.fill"
        case .dialog: "exclamationmark.bubble.fill"
        case .bottomSheet: "rectangle.bottomhalf.inset.filled"
        case .progressBar: "chart.bar.fill"
        case .progressRing: "circle.dashed.inset.filled"
        case .flowLayout: "square.grid.3x1.below.line.grid.1x2.fill"
        case .zoomableImage: "plus.magnifyingglass"
        case .coordinator: "arrow.triangle.branch"
        }
    }

    var tileColor: ADIconTileColor {
        switch self {
        case .tokens, .nativeControls: .gray
        case .text, .icon, .iconTile: .blue
        case .button, .textField, .card, .choiceRow: .indigo
        case .listRow, .avatar, .chip: .teal
        case .badge, .banner, .placeholder: .orange
        case .emptyState, .toast, .dialog: .pink
        case .bottomSheet, .progressBar, .progressRing, .flowLayout, .zoomableImage: .purple
        case .coordinator: .green
        }
    }
}
