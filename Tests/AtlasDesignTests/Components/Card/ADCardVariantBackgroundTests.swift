import SwiftUI
import Testing
@testable import AtlasDesign

struct ADCardVariantBackgroundTests {
    private let colors = ADTheme.standard.colors(for: .light)

    @Test func groupedSitsOnSecondaryGroupedBackground() {
        #expect(ADCardVariant.grouped.background(in: colors) == .color(colors.secondaryGroupedBackground))
    }

    @Test func tintedUsesTintFill() {
        #expect(ADCardVariant.tinted.background(in: colors) == .color(colors.tintFill))
    }

    @Test func materialUsesRegularMaterial() {
        #expect(ADCardVariant.material.background(in: colors) == .regularMaterial)
    }
}
