import SwiftUI

public extension ButtonStyle where Self == MSButtonStyle {
    static func ms(_ variant: MSButtonVariant = .prominent, isFullWidth: Bool = false) -> MSButtonStyle {
        MSButtonStyle(variant: variant, isFullWidth: isFullWidth)
    }
}
