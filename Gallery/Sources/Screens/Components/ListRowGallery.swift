import MoonStyle
import SwiftUI

struct ListRowGallery: View {
    private static let sortOptions: [LocalizedStringKey] = ["Due date", "Priority", "Title"]

    @State private var isAirplaneModeOn = false
    @State private var sortIndex = 0
    @State private var openCount = 0

    var body: some View {
        List {
            Section("Accessories") {
                MSListRow("Wi-Fi", systemImage: "wifi", tileColor: .blue, accessory: .value("Home"))
                MSListRow("Airplane Mode", systemImage: "airplane", tileColor: .orange, accessory: .toggle($isAirplaneModeOn))
                MSListRow("Notifications", systemImage: "bell.badge.fill", tileColor: .red, accessory: .badge(3))
                MSListRow(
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
                    MSListRow(Self.sortOptions[index], accessory: .checkmark(isSelected: sortIndex == index), action: { sortIndex = index })
                }
            }
            Section {
                MSListRow("Jane Appleseed", subtitle: "Owner") {
                    MSAvatar(name: "Jane Appleseed", color: .orange)
                }
                MSListRow("Kim Lee", subtitle: "Can edit") {
                    MSAvatar(name: "Kim Lee", color: .teal)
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
