import SwiftUI
import Testing
@testable import AtlasDesign

struct ADIconTileColorTests {
    @Test func offersThirteenSystemHues() {
        #expect(ADIconTileColor.allCases.count == 13)
    }

    @Test func mapsToSystemColors() {
        #expect(ADIconTileColor.red.color == Color(uiColor: .systemRed))
        #expect(ADIconTileColor.gray.color == Color(uiColor: .systemGray))
    }

    @Test func softFillUsesAppearanceOpacity() {
        let light = ADTheme.standard.colors(for: .light)

        #expect(light.softFill(ADIconTileColor.blue.color) == ADIconTileColor.blue.color.opacity(0.15))
    }
}
