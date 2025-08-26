import Foundation

final class ProgressStore {
    private let completedDatesKey = "completed_dates_ymd"
    private let userDefaults: UserDefaults

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
    }

    func loadCompletedDates() -> Set<String> {
        let arr = userDefaults.stringArray(forKey: completedDatesKey) ?? []
        return Set(arr)
    }

    func saveCompletedDates(_ dates: Set<String>) {
        userDefaults.set(Array(dates), forKey: completedDatesKey)
    }

    func addCompletion(for date: Date = Date()) {
        var dates = loadCompletedDates()
        dates.insert(DateUtils.ymdString(from: DateUtils.startOfDay(date)))
        saveCompletedDates(dates)
    }

    func hasCompleted(on date: Date = Date()) -> Bool {
        let ymd = DateUtils.ymdString(from: DateUtils.startOfDay(date))
        return loadCompletedDates().contains(ymd)
    }

    func currentStreak(asOf today: Date = Date()) -> Int {
        let dates = loadCompletedDates()
        var count = 0
        var cursor = DateUtils.startOfDay(today)
        while dates.contains(DateUtils.ymdString(from: cursor)) {
            count += 1
            guard let prev = DateUtils.previousDay(from: cursor) else { break }
            cursor = prev
        }
        return count
    }

    func longestStreak() -> Int {
        let dates = Array(loadCompletedDates())
            .compactMap { DateUtils.date(fromYMD: $0) }
            .sorted()
        guard !dates.isEmpty else { return 0 }
        var longest = 1
        var current = 1
        for i in 1..<dates.count {
            let prev = dates[i - 1]
            let curr = dates[i]
            if let nextOfPrev = Calendar.current.date(byAdding: .day, value: 1, to: DateUtils.startOfDay(prev)),
               DateUtils.isSameDay(nextOfPrev, curr) {
                current += 1
            } else if DateUtils.isSameDay(prev, curr) {
                // same day duplicate, ignore
            } else {
                longest = max(longest, current)
                current = 1
            }
        }
        longest = max(longest, current)
        return longest
    }
}