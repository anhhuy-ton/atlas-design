import SwiftUI

extension MoonCardVariant {
    func background(in colors: MoonColors) -> MoonCardBackground {
        switch self {
        case .grouped: .color(colors.secondaryGroupedBackground)
        case .tinted: .color(colors.tintFill)
        case .material: .regularMaterial
        }
    }
}
