import SwiftUI

public extension View {
    func adPlaceholder(isActive: Bool) -> some View {
        modifier(ADPlaceholderModifier(isActive: isActive))
    }
}

#Preview {
    VStack(alignment: .leading, spacing: 8) {
        ADText("Weekly summary", style: .headline)
        ADText("12 tasks done, 3 due tomorrow.", color: \.secondaryLabel)
    }
    .adPlaceholder(isActive: true)
    .padding()
}
