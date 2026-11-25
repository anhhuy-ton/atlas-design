import SwiftUI
import Testing
@testable import MoonUI

struct MoonIconTileColorTests {
    @Test func offersThirteenSystemHues() {
        #expect(MoonIconTileColor.allCases.count == 13)
    }

    @Test func mapsToSystemColors() {
        #expect(MoonIconTileColor.red.color == Color(uiColor: .systemRed))
        #expect(MoonIconTileColor.gray.color == Color(uiColor: .systemGray))
    }

    @Test func softFillUsesAppearanceOpacity() {
        let light = MoonTheme.standard.colors(for: .light)

        #expect(light.softFill(MoonIconTileColor.blue.color) == MoonIconTileColor.blue.color.opacity(0.15))
    }
}
