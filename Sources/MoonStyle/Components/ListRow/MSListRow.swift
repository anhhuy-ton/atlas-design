import SwiftUI

public struct MSListRow<Leading: View>: View {
    @Environment(\.msTheme) private var theme
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    private let title: LocalizedStringKey
    private let subtitle: LocalizedStringKey?
    private let accessory: MSListRowAccessory
    private let action: (() -> Void)?
    private let leading: Leading

    public init(
        _ title: LocalizedStringKey,
        subtitle: LocalizedStringKey? = nil,
        accessory: MSListRowAccessory = .none,
        action: (() -> Void)? = nil,
        @ViewBuilder leading: () -> Leading
    ) {
        self.title = title
        self.subtitle = subtitle
        self.accessory = accessory
        self.action = action
        self.leading = leading()
    }

    public var body: some View {
        switch accessory {
        case .toggle(let isOn):
            Toggle(isOn: isOn) { label }
        default:
            if let action {
                Button(action: action) { row }
            } else {
                row
            }
        }
    }

    private var row: some View {
        HStack(spacing: theme.spacing.small) {
            label
            Spacer(minLength: theme.spacing.small)
            trailing
        }
        .contentShape(Rectangle())
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    private var label: some View {
        labelLayout {
            leading
            VStack(alignment: .leading, spacing: 0) {
                MSText(title)
                if let subtitle {
                    MSText(subtitle, style: .subheadline, color: \.secondaryLabel)
                }
            }
        }
    }

    private var labelLayout: AnyLayout {
        dynamicTypeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: theme.spacing.small))
            : AnyLayout(HStackLayout(spacing: theme.spacing.medium))
    }

    @ViewBuilder
    private var trailing: some View {
        switch accessory {
        case .none, .toggle:
            EmptyView()
        case .disclosure:
            MSIcon(systemName: "chevron.right", textStyle: .footnote, color: \.tertiaryLabel)
        case .value(let value):
            MSText(value, color: \.secondaryLabel)
        case .badge(let count):
            MSBadge(count: count)
        case .checkmark(let isSelected):
            MSIcon(systemName: "checkmark", textStyle: .body, color: \.tint)
                .opacity(isSelected ? 1 : 0)
        }
    }

    private var isSelected: Bool {
        if case .checkmark(isSelected: true) = accessory { return true }
        return false
    }
}

public extension MSListRow where Leading == EmptyView {
    init(
        _ title: LocalizedStringKey,
        subtitle: LocalizedStringKey? = nil,
        accessory: MSListRowAccessory = .none,
        action: (() -> Void)? = nil
    ) {
        self.init(title, subtitle: subtitle, accessory: accessory, action: action) { EmptyView() }
    }
}

public extension MSListRow where Leading == MSIconTile {
    init(
        _ title: LocalizedStringKey,
        subtitle: LocalizedStringKey? = nil,
        systemImage: String,
        tileColor: MSIconTileColor,
        accessory: MSListRowAccessory = .none,
        action: (() -> Void)? = nil
    ) {
        self.init(title, subtitle: subtitle, accessory: accessory, action: action) {
            MSIconTile(systemName: systemImage, color: tileColor)
        }
    }
}

#Preview {
    List {
        Section("General") {
            MSListRow("Wi-Fi", systemImage: "wifi", tileColor: .blue, accessory: .value("Home"))
            MSListRow("Notifications", systemImage: "bell.badge.fill", tileColor: .red, accessory: .badge(3))
            MSListRow("Airplane Mode", systemImage: "airplane", tileColor: .orange, accessory: .toggle(.constant(true)))
            MSListRow("Privacy", subtitle: "Location, camera and more", systemImage: "hand.raised.fill", tileColor: .indigo, accessory: .disclosure)
        }
        Section("Sort by") {
            MSListRow("Date", accessory: .checkmark(isSelected: true), action: {})
            MSListRow("Name", accessory: .checkmark(isSelected: false), action: {})
        }
        Section("People") {
            MSListRow("Jane Appleseed", subtitle: "Owner") {
                MSAvatar(name: "Jane Appleseed", color: .orange)
            }
        }
    }
    .listStyle(.insetGrouped)
}
