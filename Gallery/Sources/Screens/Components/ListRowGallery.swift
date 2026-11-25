import MoonUI
import SwiftUI

struct ListRowGallery: View {
    private static let sortOptions: [LocalizedStringKey] = ["Due date", "Priority", "Title"]

    @State private var isAirplaneModeOn = false
    @State private var sortIndex = 0
    @State private var openCount = 0

    var body: some View {
        List {
            Section("Accessories") {
                MoonListRow("Wi-Fi", systemImage: "wifi", tileColor: .blue, accessory: .value("Home"))
                MoonListRow("Airplane Mode", systemImage: "airplane", tileColor: .orange, accessory: .toggle($isAirplaneModeOn))
                MoonListRow("Notifications", systemImage: "bell.badge.fill", tileColor: .red, accessory: .badge(3))
                MoonListRow(
                    "Privacy",
                    subtitle: "Location, camera and microphone",
                    systemImage: "hand.raised.fill",
                    tileColor: .indigo,
                    accessory: .disclosure,
                    action: { openCount += 1 }
                )
            }
            Section("Sort by") {
                ForEach(Self.sortOptions.indices, id: \.self) { index in
                    MoonListRow(Self.sortOptions[index], accessory: .checkmark(isSelected: sortIndex == index), action: { sortIndex = index })
                }
            }
            Section {
                MoonListRow("Jane Appleseed", subtitle: "Owner") {
                    MoonAvatar(name: "Jane Appleseed", color: .orange)
                }
                MoonListRow("Kim Lee", subtitle: "Can edit") {
                    MoonAvatar(name: "Kim Lee", color: .teal)
                }
            } header: {
                Text("People")
            } footer: {
                Text("Privacy opened \(openCount) times.")
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle(GalleryComponent.listRow.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
