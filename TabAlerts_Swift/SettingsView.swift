import SwiftUI

struct SettingsView: View {
    @State private var enableHaptics = true
    @State private var username = "Student"

    var body: some View {
        Form {
            Section(header: Text("Profile")) {
                TextField("Username", text: $username)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
            }
            Section(header: Text("Preferences")) {
                Toggle("Enable Haptics", isOn: $enableHaptics)
            }
            Section(footer: Text("Alerts block interaction until dismissed.")) {
                Text("Read more in your slides.")
            }
        }
        .navigationTitle("Settings")
    }
}
