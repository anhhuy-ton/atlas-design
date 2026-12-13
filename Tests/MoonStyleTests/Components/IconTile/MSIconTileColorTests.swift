import SwiftUI
import Testing
@testable import MoonStyle

struct MSIconTileColorTests {
    @Test func offersThirteenSystemHues() {
        #expect(MSIconTileColor.allCases.count == 13)
    }

    @Test func mapsToSystemColors() {
        #expect(MSIconTileColor.red.color == Color(uiColor: .systemRed))
        #expect(MSIconTileColor.gray.color == Color(uiColor: .systemGray))
    }

    @Test func softFillUsesAppearanceOpacity() {
        let light = MSTheme.standard.colors(for: .light)

        #expect(light.softFill(MSIconTileColor.blue.color) == MSIconTileColor.blue.color.opacity(0.15))
    }
}
