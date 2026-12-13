import MoonStyle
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
                MSListRow("Push screen \(depth + 1)", systemImage: "arrow.right", tileColor: .blue, accessory: .disclosure, action: onPush)
                if depth > 0 {
                    MSListRow("Pop", systemImage: "arrow.left", tileColor: .indigo, action: onPop)
                    MSListRow("Pop to root", systemImage: "arrow.uturn.left", tileColor: .indigo, action: onPopToRoot)
                }
            }
            Section("Presentation") {
                MSListRow("Present sheet", systemImage: "rectangle.bottomhalf.inset.filled", tileColor: .purple, action: onPresentSheet)
            }
            Section {
                MSListRow("Start child flow", systemImage: "arrow.triangle.branch", tileColor: .teal, action: onStartChild)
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
