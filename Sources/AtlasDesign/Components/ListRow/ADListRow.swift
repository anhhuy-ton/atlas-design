import SwiftUI

public struct ADListRow<Leading: View>: View {
    @Environment(\.adTheme) private var theme
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    private let title: LocalizedStringKey
    private let subtitle: LocalizedStringKey?
    private let accessory: ADListRowAccessory
    private let action: (() -> Void)?
    private let leading: Leading

    public init(
        _ title: LocalizedStringKey,
        subtitle: LocalizedStringKey? = nil,
        accessory: ADListRowAccessory = .none,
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
                ADText(title)
                if let subtitle {
                    ADText(subtitle, style: .subheadline, color: \.secondaryLabel)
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
            ADIcon(systemName: "chevron.right", textStyle: .footnote, color: \.tertiaryLabel)
        case .value(let value):
            ADText(value, color: \.secondaryLabel)
        case .badge(let count):
            ADBadge(count: count)
        case .checkmark(let isSelected):
            ADIcon(systemName: "checkmark", textStyle: .body, color: \.tint)
                .opacity(isSelected ? 1 : 0)
        }
    }

    private var isSelected: Bool {
        if case .checkmark(isSelected: true) = accessory { return true }
        return false
    }
}

public extension ADListRow where Leading == EmptyView {
    init(
        _ title: LocalizedStringKey,
        subtitle: LocalizedStringKey? = nil,
        accessory: ADListRowAccessory = .none,
        action: (() -> Void)? = nil
    ) {
        self.init(title, subtitle: subtitle, accessory: accessory, action: action) { EmptyView() }
    }
}

public extension ADListRow where Leading == ADIconTile {
    init(
        _ title: LocalizedStringKey,
        subtitle: LocalizedStringKey? = nil,
        systemImage: String,
        tileColor: ADIconTileColor,
        accessory: ADListRowAccessory = .none,
        action: (() -> Void)? = nil
    ) {
        self.init(title, subtitle: subtitle, accessory: accessory, action: action) {
            ADIconTile(systemName: systemImage, color: tileColor)
        }
    }
}

#Preview {
    List {
        Section("General") {
            ADListRow("Wi-Fi", systemImage: "wifi", tileColor: .blue, accessory: .value("Home"))
            ADListRow("Notifications", systemImage: "bell.badge.fill", tileColor: .red, accessory: .badge(3))
            ADListRow("Airplane Mode", systemImage: "airplane", tileColor: .orange, accessory: .toggle(.constant(true)))
            ADListRow("Privacy", subtitle: "Location, camera and more", systemImage: "hand.raised.fill", tileColor: .indigo, accessory: .disclosure)
        }
        Section("Sort by") {
            ADListRow("Date", accessory: .checkmark(isSelected: true), action: {})
            ADListRow("Name", accessory: .checkmark(isSelected: false), action: {})
        }
        Section("People") {
            ADListRow("Jane Appleseed", subtitle: "Owner") {
                ADAvatar(name: "Jane Appleseed", color: .orange)
            }
        }
    }
    .listStyle(.insetGrouped)
}
