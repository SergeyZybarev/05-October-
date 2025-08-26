import Foundation
import Combine

final class SettingsStore: ObservableObject {
    @Published var hapticsEnabled: Bool {
        didSet { userDefaults.set(hapticsEnabled, forKey: Keys.hapticsEnabled) }
    }

    @Published var reminderTime: Date {
        didSet { userDefaults.set(reminderTime.timeIntervalSince1970, forKey: Keys.reminderTime) }
    }

    private let userDefaults: UserDefaults

    private enum Keys {
        static let hapticsEnabled = "settings_haptics_enabled"
        static let reminderTime = "settings_reminder_time_unix"
    }

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
        if userDefaults.object(forKey: Keys.hapticsEnabled) == nil {
            userDefaults.set(true, forKey: Keys.hapticsEnabled)
        }
        let enabled = userDefaults.bool(forKey: Keys.hapticsEnabled)
        self.hapticsEnabled = enabled

        if let ts = userDefaults.object(forKey: Keys.reminderTime) as? TimeInterval {
            self.reminderTime = Date(timeIntervalSince1970: ts)
        } else {
            var comps = DateComponents()
            comps.hour = 8
            comps.minute = 0
            self.reminderTime = Calendar.current.date(from: comps) ?? Date()
        }
    }

    var reminderHourMinuteComponents: DateComponents {
        let comps = Calendar.current.dateComponents([.hour, .minute], from: reminderTime)
        return comps
    }
}