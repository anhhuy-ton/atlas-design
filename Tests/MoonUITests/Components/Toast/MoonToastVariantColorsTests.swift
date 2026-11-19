import SwiftUI
import Testing
@testable import MoonUI

struct MoonToastVariantColorsTests {
    private let colors = MoonColorScheme.oceanDepthsLight

    @Test func standardUsesSurfaceRoles() {
        #expect(MoonToastVariant.standard.containerColor(in: colors) == colors.surface)
        #expect(MoonToastVariant.standard.contentColor(in: colors) == colors.onSurface)
        #expect(MoonToastVariant.standard.borderColor(in: colors) == colors.outlineVariant)
    }

    @Test func errorUsesErrorContainerRoles() {
        #expect(MoonToastVariant.error.containerColor(in: colors) == colors.errorContainer)
        #expect(MoonToastVariant.error.contentColor(in: colors) == colors.onErrorContainer)
        #expect(MoonToastVariant.error.borderColor(in: colors) == colors.error)
    }
}
