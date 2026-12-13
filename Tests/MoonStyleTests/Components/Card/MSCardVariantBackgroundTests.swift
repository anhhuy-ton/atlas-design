import SwiftUI
import Testing
@testable import MoonStyle

struct MSCardVariantBackgroundTests {
    private let colors = MSTheme.standard.colors(for: .light)

    @Test func groupedSitsOnSecondaryGroupedBackground() {
        #expect(MSCardVariant.grouped.background(in: colors) == .color(colors.secondaryGroupedBackground))
    }

    @Test func tintedUsesTintFill() {
        #expect(MSCardVariant.tinted.background(in: colors) == .color(colors.tintFill))
    }

    @Test func materialUsesRegularMaterial() {
        #expect(MSCardVariant.material.background(in: colors) == .regularMaterial)
    }
}
