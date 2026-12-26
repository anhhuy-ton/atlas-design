import SwiftUI

public extension ButtonStyle where Self == ADButtonStyle {
    static func ad(_ variant: ADButtonVariant = .prominent, isFullWidth: Bool = false) -> ADButtonStyle {
        ADButtonStyle(variant: variant, isFullWidth: isFullWidth)
    }
}
