import Foundation
import UserNotifications
import Combine

final class NotificationService: ObservableObject {
    @Published private(set) var authorizationStatus: UNAuthorizationStatus = .notDetermined

    private let center = UNUserNotificationCenter.current()
    private let dailyId = "daily_meditation_reminder"
    private var cancellables: Set<AnyCancellable> = []
    private let settingsStore: SettingsStore

    init(settingsStore: SettingsStore) {
        self.settingsStore = settingsStore
        refreshAuthorizationStatus()
    }

    func requestAuthorizationIfNeeded() {
        center.getNotificationSettings { [weak self] settings in
            DispatchQueue.main.async {
                self?.authorizationStatus = settings.authorizationStatus
                guard settings.authorizationStatus == .notDetermined else { return }
                self?.requestAuthorization()
            }
        }
    }

    func requestAuthorization() {
        center.requestAuthorization(options: [.alert, .sound, .badge]) { [weak self] granted, _ in
            DispatchQueue.main.async {
                self?.refreshAuthorizationStatus()
                if granted {
                    self?.scheduleDailyReminder(at: self?.settingsStore.reminderHourMinuteComponents ?? DateComponents(hour: 8, minute: 0))
                }
            }
        }
    }

    func refreshAuthorizationStatus() {
        center.getNotificationSettings { [weak self] settings in
            DispatchQueue.main.async {
                self?.authorizationStatus = settings.authorizationStatus
            }
        }
    }

    func scheduleDailyReminder(at components: DateComponents) {
        removeDailyReminder()
        let content = UNMutableNotificationContent()
        content.title = "Time to Meditate"
        content.body = "Take a few minutes today to breathe and reset."
        content.sound = .default

        var triggerComponents = DateComponents()
        triggerComponents.hour = components.hour
        triggerComponents.minute = components.minute
        let trigger = UNCalendarNotificationTrigger(dateMatching: triggerComponents, repeats: true)

        let request = UNNotificationRequest(identifier: dailyId, content: content, trigger: trigger)
        center.add(request, withCompletionHandler: nil)
    }

    func removeDailyReminder() {
        center.removePendingNotificationRequests(withIdentifiers: [dailyId])
    }
}