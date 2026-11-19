import CoreGraphics

struct MoonFlowArrangement: Equatable {
    let origins: [CGPoint]
    let size: CGSize

    init(sizes: [CGSize], maxWidth: CGFloat, spacing: CGFloat) {
        var origins: [CGPoint] = []
        var cursor = CGPoint.zero
        var rowHeight: CGFloat = 0
        var usedWidth: CGFloat = 0
        for size in sizes {
            if cursor.x > 0, cursor.x + size.width > maxWidth {
                cursor = CGPoint(x: 0, y: cursor.y + rowHeight + spacing)
                rowHeight = 0
            }
            origins.append(cursor)
            usedWidth = max(usedWidth, cursor.x + size.width)
            cursor.x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }
        self.origins = origins
        self.size = CGSize(width: usedWidth, height: cursor.y + rowHeight)
    }
}
