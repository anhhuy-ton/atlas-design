import SwiftUI
import Testing
@testable import MoonUI

struct MoonCardVariantBackgroundTests {
    private let colors = MoonTheme.standard.colors(for: .light)

    @Test func groupedSitsOnSecondaryGroupedBackground() {
        #expect(MoonCardVariant.grouped.background(in: colors) == .color(colors.secondaryGroupedBackground))
    }

    @Test func tintedUsesTintFill() {
        #expect(MoonCardVariant.tinted.background(in: colors) == .color(colors.tintFill))
    }

    @Test func materialUsesRegularMaterial() {
        #expect(MoonCardVariant.material.background(in: colors) == .regularMaterial)
    }
}
