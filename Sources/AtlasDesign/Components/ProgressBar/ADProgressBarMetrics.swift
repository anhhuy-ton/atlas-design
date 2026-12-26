import CoreGraphics

enum ADProgressBarMetrics {
    static let trackHeight: CGFloat = 6
    static let passMarkHeight: CGFloat = 12
    static var verticalInset: CGFloat { (passMarkHeight - trackHeight) / 2 }
}
