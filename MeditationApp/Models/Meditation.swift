import Foundation

struct BreathingPhaseDurations: Codable, Equatable {
    let inhaleSeconds: Int
    let holdTopSeconds: Int
    let exhaleSeconds: Int
    let holdBottomSeconds: Int
}

struct Meditation: Identifiable, Codable, Equatable {
    let id: UUID
    let title: String
    let durationSeconds: Int
    let shortDescription: String
    let breathingPattern: BreathingPhaseDurations

    init(id: UUID = UUID(), title: String, durationSeconds: Int, shortDescription: String, breathingPattern: BreathingPhaseDurations) {
        self.id = id
        self.title = title
        self.durationSeconds = durationSeconds
        self.shortDescription = shortDescription
        self.breathingPattern = breathingPattern
    }
}

enum SampleMeditations {
    static let boxBreathing = Meditation(
        title: "Box Breathing",
        durationSeconds: 300,
        shortDescription: "Calm with 4-4-4-4 breath.",
        breathingPattern: .init(inhaleSeconds: 4, holdTopSeconds: 4, exhaleSeconds: 4, holdBottomSeconds: 4)
    )

    static let calmBreath478 = Meditation(
        title: "4-7-8 Breathing",
        durationSeconds: 240,
        shortDescription: "Relax with 4-7-8 pattern.",
        breathingPattern: .init(inhaleSeconds: 4, holdTopSeconds: 7, exhaleSeconds: 8, holdBottomSeconds: 0)
    )

    static let gentleFocus = Meditation(
        title: "Gentle Focus",
        durationSeconds: 600,
        shortDescription: "Soft attention and even breaths.",
        breathingPattern: .init(inhaleSeconds: 5, holdTopSeconds: 0, exhaleSeconds: 5, holdBottomSeconds: 0)
    )

    static let all: [Meditation] = [boxBreathing, calmBreath478, gentleFocus]
}