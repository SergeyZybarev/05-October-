import Foundation
import Combine

final class ProgressViewModel: ObservableObject {
    @Published private(set) var currentStreakDays: Int = 0
    @Published private(set) var longestStreakDays: Int = 0
    @Published private(set) var completedToday: Bool = false

    private let store: ProgressStore

    init(store: ProgressStore = ProgressStore()) {
        self.store = store
        refresh()
    }

    func refresh() {
        currentStreakDays = store.currentStreak()
        longestStreakDays = store.longestStreak()
        completedToday = store.hasCompleted()
    }

    func markTodayCompleted() {
        store.addCompletion()
        refresh()
    }
}