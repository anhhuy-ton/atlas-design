import MoonUI
import SwiftUI

struct TokensGallery: View {
    private static let colorRoles: [(name: String, color: KeyPath<MoonColors, Color>)] = [
        ("tint", \.tint),
        ("tintFill", \.tintFill),
        ("label", \.label),
        ("secondaryLabel", \.secondaryLabel),
        ("groupedBackground", \.groupedBackground),
        ("secondaryGroupedBackground", \.secondaryGroupedBackground),
        ("fill", \.fill),
        ("separator", \.separator),
        ("success", \.success),
        ("warning", \.warning),
        ("destructive", \.destructive),
        ("info", \.info)
    ]

    @Environment(\.moonTheme) private var theme
    @Environment(\.moonColors) private var colors
    @State private var isPlayfulShown = true

    var body: some View {
        GalleryScreen(.tokens) {
            GallerySection("Colors") {
                VStack(spacing: theme.spacing.small) {
                    ForEach(Self.colorRoles, id: \.name) { role in
                        HStack(spacing: theme.spacing.small) {
                            RoundedRectangle(cornerRadius: theme.shapes.small, style: .continuous)
                                .fill(colors[keyPath: role.color])
                                .overlay(
                                    RoundedRectangle(cornerRadius: theme.shapes.small, style: .continuous)
                                        .strokeBorder(colors.separator, lineWidth: theme.stroke.thin)
                                )
                                .frame(width: theme.spacing.extraLarge, height: theme.spacing.extraLarge)
                            MoonText(verbatim: role.name, style: .subheadline)
                            Spacer()
                        }
                    }
                }
            }
            GallerySection("Spacing") {
                VStack(alignment: .leading, spacing: theme.spacing.small) {
                    spacingRow("extraSmall", theme.spacing.extraSmall)
                    spacingRow("small", theme.spacing.small)
                    spacingRow("medium", theme.spacing.medium)
                    spacingRow("large", theme.spacing.large)
                    spacingRow("extraLarge", theme.spacing.extraLarge)
                }
            }
            GallerySection("Shapes") {
                MoonFlowLayout(spacing: theme.spacing.medium) {
                    shapeTile("small", theme.shapes.small)
                    shapeTile("medium", theme.shapes.medium)
                    shapeTile("large", theme.shapes.large)
                    shapeTile("extraLarge", theme.shapes.extraLarge)
                }
            }
            GallerySection("Elevation") {
                HStack(spacing: theme.spacing.large) {
                    elevationTile("none", \.none)
                    elevationTile("floating", \.floating)
                }
            }
            GallerySection("Motion") {
                MoonButton(isPlayfulShown ? "Hide" : "Show", variant: .bordered) {
                    isPlayfulShown.toggle()
                }
                .controlSize(.small)
                if isPlayfulShown {
                    MoonBadge("Playful spring", tone: .tint)
                        .transition(.scale.combined(with: .opacity))
                }
            }
            .animation(theme.motion.playful, value: isPlayfulShown)
        }
    }

    private func spacingRow(_ name: String, _ value: CGFloat) -> some View {
        HStack(spacing: theme.spacing.small) {
            Rectangle()
                .fill(colors.tint)
                .frame(width: value, height: theme.spacing.medium)
            MoonText(verbatim: "\(name) · \(Int(value))", style: .footnote, color: \.secondaryLabel)
        }
    }

    private func shapeTile(_ name: String, _ radius: CGFloat) -> some View {
        VStack(spacing: theme.spacing.extraSmall) {
            RoundedRectangle(cornerRadius: radius, style: .continuous)
                .fill(colors.tintFill)
                .frame(width: theme.spacing.extraLarge * 2, height: theme.spacing.extraLarge * 2)
            MoonText(verbatim: name, style: .caption1, color: \.secondaryLabel)
        }
    }

    private func elevationTile(_ name: String, _ level: KeyPath<MoonElevation, MoonShadow>) -> some View {
        MoonText(verbatim: name, style: .footnote)
            .frame(width: theme.spacing.extraLarge * 3, height: theme.spacing.extraLarge * 2)
            .background(
                RoundedRectangle(cornerRadius: theme.shapes.large, style: .continuous)
                    .fill(colors.secondaryGroupedBackground)
                    .moonElevation(level)
            )
    }
}
