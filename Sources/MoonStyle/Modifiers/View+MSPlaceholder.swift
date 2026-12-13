import SwiftUI

public extension View {
    func msPlaceholder(isActive: Bool) -> some View {
        modifier(MSPlaceholderModifier(isActive: isActive))
    }
}

#Preview {
    VStack(alignment: .leading, spacing: 8) {
        MSText("Weekly summary", style: .headline)
        MSText("12 tasks done, 3 due tomorrow.", color: \.secondaryLabel)
    }
    .msPlaceholder(isActive: true)
    .padding()
}
