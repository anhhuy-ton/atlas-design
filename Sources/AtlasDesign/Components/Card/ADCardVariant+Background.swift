import SwiftUI

extension ADCardVariant {
    func background(in colors: ADColors) -> ADCardBackground {
        switch self {
        case .grouped: .color(colors.secondaryGroupedBackground)
        case .tinted: .color(colors.tintFill)
        case .material: .regularMaterial
        }
    }
}
