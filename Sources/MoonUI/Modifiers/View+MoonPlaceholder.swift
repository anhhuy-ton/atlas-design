import SwiftUI

public extension View {
    func moonPlaceholder(isActive: Bool) -> some View {
        modifier(MoonPlaceholderModifier(isActive: isActive))
    }
}

#Preview {
    VStack(alignment: .leading, spacing: 8) {
        MoonText("Weekly summary", style: .headline)
        MoonText("12 tasks done, 3 due tomorrow.", color: \.secondaryLabel)
    }
    .moonPlaceholder(isActive: true)
    .padding()
}
