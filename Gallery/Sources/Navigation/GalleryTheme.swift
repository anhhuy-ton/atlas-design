import MoonStyle

enum GalleryTheme: String, CaseIterable, Identifiable {
    case standard
    case oceanDepths

    var id: Self { self }

    var title: String {
        switch self {
        case .standard: "Standard"
        case .oceanDepths: "Ocean Depths"
        }
    }

    var theme: MSTheme {
        switch self {
        case .standard: .standard
        case .oceanDepths: .oceanDepths
        }
    }
}
