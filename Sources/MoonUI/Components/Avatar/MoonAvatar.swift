import SwiftUI

public struct MoonAvatar: View {
    @Environment(\.moonColors) private var colors
    @ScaledMetric(relativeTo: .body) private var scale: CGFloat = 1
    private let name: String
    private let image: Image?
    private let color: MoonIconTileColor
    private let size: MoonAvatarSize

    public init(name: String, color: MoonIconTileColor = .blue, size: MoonAvatarSize = .medium) {
        self.name = name
        self.image = nil
        self.color = color
        self.size = size
    }

    public init(image: Image, name: String, size: MoonAvatarSize = .medium) {
        self.name = name
        self.image = image
        self.color = .gray
        self.size = size
    }

    nonisolated static func initials(from name: String) -> String {
        let words = name.split { character in character.isWhitespace }
        guard let first = words.first?.first else { return "" }
        guard words.count > 1, let last = words.last?.first else { return String(first).uppercased() }
        return String([first, last]).uppercased()
    }

    public var body: some View {
        content
            .frame(width: diameter, height: diameter)
            .clipShape(Circle())
            .accessibilityElement()
            .accessibilityLabel(Text(verbatim: name))
            .accessibilityAddTraits(.isImage)
    }

    @ViewBuilder
    private var content: some View {
        if let image {
            image
                .resizable()
                .scaledToFill()
        } else {
            Text(verbatim: Self.initials(from: name))
                .moonTextStyle(size.textStyle, weight: .semibold)
                .fontDesign(.rounded)
                .foregroundStyle(color.color)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(colors.softFill(color.color))
        }
    }

    private var diameter: CGFloat {
        size.diameter * scale
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(ColorScheme.allCases, id: \.self) { appearance in
            HStack(spacing: 12) {
                MoonAvatar(name: "Jane Appleseed", color: .orange, size: .small)
                MoonAvatar(name: "Kim Lee", color: .teal)
                MoonAvatar(name: "Moon", color: .indigo, size: .large)
                MoonAvatar(image: Image(systemName: "person.crop.circle.fill"), name: "Placeholder")
            }
            .padding()
            .moonBackground(\.groupedBackground)
            .environment(\.colorScheme, appearance)
        }
    }
}
