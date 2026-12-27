import SwiftUI
import Testing
import UIKit
@testable import AtlasDesign

struct ADThemeMidnightTests {
    private static let minimumTextContrast = 4.5

    @Test func otherThemesKeepSystemNeutrals() {
        #expect(ADTheme.standard.neutral == .system)
        #expect(ADTheme.oceanDepths.neutral == .system)
    }

    @Test func colorsFollowThemeNeutrals() {
        let colors = ADTheme.midnight.colors(for: .dark)

        #expect(colors.label == ADTheme.midnight.neutral.label)
        #expect(colors.secondaryGroupedBackground == ADTheme.midnight.neutral.secondaryGroupedBackground)
        #expect(colors.separator == ADTheme.midnight.neutral.separator)
    }

    @Test(arguments: [UIUserInterfaceStyle.light, .dark])
    func cardsStandOutFromThePageAndNestedCardsFromCards(style: UIUserInterfaceStyle) {
        let neutral = ADTheme.midnight.neutral
        let page = resolved(neutral.groupedBackground, style)
        let card = resolved(neutral.secondaryGroupedBackground, style)

        #expect(page != card)
        #expect(card != resolved(neutral.tertiaryGroupedBackground, style))
    }

    @Test(arguments: [UIUserInterfaceStyle.light, .dark])
    func textIsReadableOnEveryBackground(style: UIUserInterfaceStyle) {
        let neutral = ADTheme.midnight.neutral
        let backgrounds = [
            neutral.background, neutral.secondaryBackground, neutral.tertiaryBackground,
            neutral.groupedBackground, neutral.secondaryGroupedBackground, neutral.tertiaryGroupedBackground
        ]
        for background in backgrounds {
            for text in [neutral.label, neutral.secondaryLabel] {
                #expect(contrast(text, on: background, style) >= Self.minimumTextContrast)
            }
        }
    }

    @Test(arguments: [UIUserInterfaceStyle.light, .dark])
    func tintAndStatusAreReadableOnCards(style: UIUserInterfaceStyle) {
        let theme = ADTheme.midnight
        let accents = [theme.tint, theme.status.success, theme.status.warning, theme.status.destructive, theme.status.info]
        for accent in accents {
            #expect(contrast(accent, on: theme.neutral.secondaryGroupedBackground, style) >= Self.minimumTextContrast)
        }
    }

    private func resolved(_ color: Color, _ style: UIUserInterfaceStyle) -> [Double] {
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        var alpha: CGFloat = 0
        UIColor(color)
            .resolvedColor(with: UITraitCollection(userInterfaceStyle: style))
            .getRed(&red, green: &green, blue: &blue, alpha: &alpha)
        return [red, green, blue, alpha].map(Double.init)
    }

    private func contrast(_ text: Color, on background: Color, _ style: UIUserInterfaceStyle) -> Double {
        let back = resolved(background, style)
        let front = resolved(text, style)
        let opacity = front[3]
        let blended = zip(front, back).prefix(3).map { $0 * opacity + $1 * (1 - opacity) }
        let luminances = [luminance(blended), luminance(back)].sorted()
        return (luminances[1] + 0.05) / (luminances[0] + 0.05)
    }

    private func luminance(_ channels: [Double]) -> Double {
        let linear = channels.prefix(3).map { $0 <= 0.04045 ? $0 / 12.92 : pow(($0 + 0.055) / 1.055, 2.4) }
        return 0.2126 * linear[0] + 0.7152 * linear[1] + 0.0722 * linear[2]
    }
}
