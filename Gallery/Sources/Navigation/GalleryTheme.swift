import AtlasDesign

enum GalleryTheme: String, CaseIterable, Identifiable {
    case standard
    case oceanDepths
    case midnight

    var id: Self { self }

    var title: String {
        switch self {
        case .standard: "Standard"
        case .oceanDepths: "Ocean Depths"
        case .midnight: "Midnight"
        }
    }

    var theme: ADTheme {
        switch self {
        case .standard: .standard
        case .oceanDepths: .oceanDepths
        case .midnight: .midnight
        }
    }
}
