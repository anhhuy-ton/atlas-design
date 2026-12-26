import AtlasDesign
import SwiftUI

struct NativeControlsGallery: View {
    @State private var isOn = true
    @State private var segment = 0
    @State private var priority = 1
    @State private var volume = 0.6
    @State private var count = 3
    @State private var date = Date.now

    var body: some View {
        List {
            Section {
                Toggle("Daily reminder", isOn: $isOn)
                Picker("View", selection: $segment) {
                    Text("Day").tag(0)
                    Text("Week").tag(1)
                    Text("Month").tag(2)
                }
                .pickerStyle(.segmented)
                Picker("Priority", selection: $priority) {
                    Text("Low").tag(0)
                    Text("Medium").tag(1)
                    Text("High").tag(2)
                }
                .pickerStyle(.menu)
                Stepper("Repeats \(count) times", value: $count, in: 1...10)
                DatePicker("Due", selection: $date, displayedComponents: [.date, .hourAndMinute])
            } header: {
                Text("Tinted by adTheme")
            } footer: {
                Text("AtlasDesign does not wrap these controls; the theme tint reaches them through the environment.")
            }
            Section("Progress") {
                Slider(value: $volume)
                ProgressView(value: volume)
                HStack {
                    ProgressView()
                    ProgressView()
                        .controlSize(.large)
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle(GalleryComponent.nativeControls.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
