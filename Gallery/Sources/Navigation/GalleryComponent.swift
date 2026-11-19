enum GalleryComponent: String, CaseIterable, Identifiable, Hashable {
    case text
    case icon
    case button
    case textField
    case card
    case spinner
    case emptyState
    case toast
    case dialog
    case bottomSheet
    case progressBar
    case flowLayout

    var id: Self { self }

    var title: String {
        switch self {
        case .text: "Text"
        case .icon: "Icon"
        case .button: "Button"
        case .textField: "TextField"
        case .card: "Card"
        case .spinner: "Spinner"
        case .emptyState: "EmptyState"
        case .toast: "Toast"
        case .dialog: "Dialog"
        case .bottomSheet: "BottomSheet"
        case .progressBar: "ProgressBar"
        case .flowLayout: "FlowLayout"
        }
    }

    var systemImage: String {
        switch self {
        case .text: "textformat"
        case .icon: "star"
        case .button: "rectangle.and.hand.point.up.left"
        case .textField: "character.cursor.ibeam"
        case .card: "rectangle.on.rectangle"
        case .spinner: "circle.dashed"
        case .emptyState: "tray"
        case .toast: "text.bubble"
        case .dialog: "macwindow"
        case .bottomSheet: "rectangle.bottomhalf.inset.filled"
        case .progressBar: "chart.bar.fill"
        case .flowLayout: "square.grid.3x1.below.line.grid.1x2"
        }
    }
}
