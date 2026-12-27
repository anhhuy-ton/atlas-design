import SwiftUI

public extension ADTheme {
    static let midnight = ADTheme(
        tint: Color(light: Color(hex: 0x543FE4), dark: Color(hex: 0x786DFF)),
        neutral: ADNeutralColors(
            label: Color(light: Color(hex: 0x000000, opacity: 0.85), dark: .white),
            secondaryLabel: Color(light: Color(hex: 0x5D6C79), dark: Color(hex: 0xFFFFFF, opacity: 0.7)),
            tertiaryLabel: Color(light: Color(hex: 0x8E8E8E), dark: Color(hex: 0xFFFFFF, opacity: 0.5)),
            quaternaryLabel: Color(light: Color(hex: 0xCCCCCC), dark: Color(hex: 0x333333)),
            background: Color(light: .white, dark: .black),
            secondaryBackground: Color(light: Color(hex: 0xF5F5F5), dark: Color(hex: 0x141414)),
            tertiaryBackground: Color(light: .white, dark: Color(hex: 0x272727)),
            groupedBackground: Color(light: Color(hex: 0xF5F5F5), dark: .black),
            secondaryGroupedBackground: Color(light: .white, dark: Color(hex: 0x141414)),
            tertiaryGroupedBackground: Color(light: Color(hex: 0xF5F5F5), dark: Color(hex: 0x272727)),
            separator: Color(light: Color(hex: 0xE1E1E1), dark: Color(hex: 0x272727)),
            opaqueSeparator: Color(light: Color(hex: 0xE1E1E1), dark: Color(hex: 0x272727))
        ),
        status: ADStatusColors(
            success: Color(light: Color(hex: 0x277E1E), dark: Color(hex: 0x41CC45)),
            warning: Color(light: Color(hex: 0x815F03), dark: Color(hex: 0xEFB759)),
            destructive: Color(light: Color(hex: 0xC41A16), dark: Color(hex: 0xFF2C38)),
            info: Color(light: Color(hex: 0x0F68A0), dark: Color(hex: 0x00A0FF))
        )
    )
}
