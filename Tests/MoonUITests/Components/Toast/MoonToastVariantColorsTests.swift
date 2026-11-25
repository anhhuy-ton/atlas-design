import SwiftUI
import Testing
@testable import MoonUI

struct MoonToastVariantColorsTests {
    private let colors = MoonTheme.standard.colors(for: .light)

    @Test func standardUsesSurfaceRoles() {
        #expect(MoonToastVariant.standard.containerColor(in: colors) == colors.groupedBackground)
        #expect(MoonToastVariant.standard.contentColor(in: colors) == colors.label)
        #expect(MoonToastVariant.standard.borderColor(in: colors) == colors.separator)
    }

    @Test func errorUsesErrorContainerRoles() {
        #expect(MoonToastVariant.error.containerColor(in: colors) == colors.destructiveFill)
        #expect(MoonToastVariant.error.contentColor(in: colors) == colors.destructive)
        #expect(MoonToastVariant.error.borderColor(in: colors) == colors.destructive)
    }
}
