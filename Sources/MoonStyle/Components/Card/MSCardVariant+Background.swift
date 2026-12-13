import SwiftUI

extension MSCardVariant {
    func background(in colors: MSColors) -> MSCardBackground {
        switch self {
        case .grouped: .color(colors.secondaryGroupedBackground)
        case .tinted: .color(colors.tintFill)
        case .material: .regularMaterial
        }
    }
}
