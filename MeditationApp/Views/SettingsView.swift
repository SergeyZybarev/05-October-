import SwiftUI
import UserNotifications

struct SettingsView: View {
    @StateObject private var settings = SettingsStore()
    @EnvironmentObject var notificationService: NotificationService

    var body: some View {
        NavigationStack {
            Form {
                Section("Haptics") {
                    Toggle("Enable Haptics", isOn: $settings.hapticsEnabled)
                }

                Section("Daily Reminder") {
                    DatePicker("Time", selection: $settings.reminderTime, displayedComponents: .hourAndMinute)
                        .onChange(of: settings.reminderTime) { _, newValue in
                            let comps = Calendar.current.dateComponents([.hour, .minute], from: newValue)
                            notificationService.scheduleDailyReminder(at: comps)
                        }

                    Button("Request Notification Permission") {
                        notificationService.requestAuthorization()
                    }
                }
            }
            .navigationTitle("Settings")
        }
    }
}

#Preview {
    SettingsView()
        .environmentObject(NotificationService(settingsStore: SettingsStore()))
}