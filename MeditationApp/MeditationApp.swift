import SwiftUI

@main
struct MeditationApp: App {
    @StateObject private var progressViewModel = ProgressViewModel()
    @StateObject private var settingsStore = SettingsStore()
    @StateObject private var notificationService: NotificationService

    init() {
        let settings = SettingsStore()
        _notificationService = StateObject(wrappedValue: NotificationService(settingsStore: settings))
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(progressViewModel)
                .environmentObject(notificationService)
                .onAppear {
                    notificationService.requestAuthorizationIfNeeded()
                }
        }
    }
}