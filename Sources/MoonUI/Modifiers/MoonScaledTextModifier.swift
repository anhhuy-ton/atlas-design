import SwiftUI
import UIKit

struct MoonScaledTextModifier: ViewModifier {
    private let style: MoonTextStyle
    @ScaledMetric private var size: CGFloat
    @ScaledMetric private var lineHeight: CGFloat

    init(style: MoonTextStyle) {
        self.style = style
        _size = ScaledMetric(wrappedValue: style.size, relativeTo: style.relativeTo)
        _lineHeight = ScaledMetric(wrappedValue: style.lineHeight, relativeTo: style.relativeTo)
    }

    func body(content: Content) -> some View {
        content
            .font(.system(size: size, weight: style.weight))
            .tracking(style.tracking)
            .lineSpacing(lineSpacing)
    }

    private var lineSpacing: CGFloat {
        max(0, lineHeight - UIFont.systemFont(ofSize: size).lineHeight)
    }
}
