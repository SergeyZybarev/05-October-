import Foundation
import Combine

final class SessionViewModel: ObservableObject {
    enum Phase: String {
        case inhale
        case holdTop
        case exhale
        case holdBottom
        case finished
    }

    @Published private(set) var phase: Phase = .inhale
    @Published private(set) var phaseRemaining: Int = 0
    @Published private(set) var totalRemaining: Int
    @Published private(set) var isRunning: Bool = false

    let meditation: Meditation

    private var timer: AnyCancellable?
    private var pattern: [Phase]
    private var patternIndex: Int = 0
    private var phaseDurations: [Phase: Int]
    private let onPhaseChange: (() -> Void)?
    private let onCompleted: (() -> Void)?

    init(meditation: Meditation, onPhaseChange: (() -> Void)? = nil, onCompleted: (() -> Void)? = nil) {
        self.meditation = meditation
        self.totalRemaining = meditation.durationSeconds
        self.onPhaseChange = onPhaseChange
        self.onCompleted = onCompleted
        self.phaseDurations = [
            .inhale: meditation.breathingPattern.inhaleSeconds,
            .holdTop: meditation.breathingPattern.holdTopSeconds,
            .exhale: meditation.breathingPattern.exhaleSeconds,
            .holdBottom: meditation.breathingPattern.holdBottomSeconds
        ]
        self.pattern = [.inhale, .holdTop, .exhale, .holdBottom].filter { phaseDurations[$0, default: 0] > 0 }
        if self.pattern.isEmpty { self.pattern = [.inhale, .exhale] }
        resetPhase()
    }

    func start() {
        guard !isRunning, totalRemaining > 0 else { return }
        isRunning = true
        timer = Timer.publish(every: 1.0, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                self?.tick()
            }
    }

    func pause() {
        isRunning = false
        timer?.cancel()
        timer = nil
    }

    func reset() {
        pause()
        totalRemaining = meditation.durationSeconds
        patternIndex = 0
        resetPhase()
    }

    private func resetPhase() {
        phase = pattern[patternIndex]
        phaseRemaining = phaseDurations[phase, default: 0]
        if phaseRemaining == 0 {
            advancePhase()
        }
    }

    private func advancePhase() {
        patternIndex = (patternIndex + 1) % pattern.count
        phase = pattern[patternIndex]
        phaseRemaining = phaseDurations[phase, default: 0]
        onPhaseChange?()
    }

    private func tick() {
        guard totalRemaining > 0 else {
            finish()
            return
        }
        totalRemaining -= 1

        if phaseRemaining > 0 {
            phaseRemaining -= 1
        }

        if phaseRemaining == 0 {
            advancePhase()
        }

        if totalRemaining == 0 {
            finish()
        }
    }

    private func finish() {
        pause()
        phase = .finished
        onCompleted?()
    }
}