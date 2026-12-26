import AtlasDesign
import SwiftUI

struct CoordinatorDemoSettings: View {
    let onDone: () -> Void

    var body: some View {
        NavigationStack {
            List {
                ADListRow("Presented as", systemImage: "rectangle.bottomhalf.inset.filled", tileColor: .purple, accessory: .value("Sheet"))
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done", action: onDone)
                }
            }
        }
        .presentationDetents([.medium])
    }
}
