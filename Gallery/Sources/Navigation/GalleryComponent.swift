enum GalleryComponent: String, CaseIterable, Identifiable, Hashable {
    case text
    case icon
    case button
    case textField
    case card
    case spinner
    case emptyState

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
        }
    }
}
