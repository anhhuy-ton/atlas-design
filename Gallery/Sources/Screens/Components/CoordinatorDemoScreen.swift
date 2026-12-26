import AtlasDesign
import SwiftUI

struct CoordinatorDemoScreen: View {
    let depth: Int
    let finishedOnboardingCount: Int
    let onPush: () -> Void
    let onPop: () -> Void
    let onPopToRoot: () -> Void
    let onPresentSheet: () -> Void
    let onStartChild: () -> Void

    var body: some View {
        List {
            Section("Stack") {
                ADListRow("Push screen \(depth + 1)", systemImage: "arrow.right", tileColor: .blue, accessory: .disclosure, action: onPush)
                if depth > 0 {
                    ADListRow("Pop", systemImage: "arrow.left", tileColor: .indigo, action: onPop)
                    ADListRow("Pop to root", systemImage: "arrow.uturn.left", tileColor: .indigo, action: onPopToRoot)
                }
            }
            Section("Presentation") {
                ADListRow("Present sheet", systemImage: "rectangle.bottomhalf.inset.filled", tileColor: .purple, action: onPresentSheet)
            }
            Section {
                ADListRow("Start child flow", systemImage: "arrow.triangle.branch", tileColor: .teal, action: onStartChild)
            } header: {
                Text("Child coordinator")
            } footer: {
                Text("Child flow finished \(finishedOnboardingCount) times.")
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle(depth == 0 ? "Root" : "Screen \(depth)")
        .navigationBarTitleDisplayMode(.inline)
    }
}
