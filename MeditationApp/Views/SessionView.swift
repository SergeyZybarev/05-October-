import SwiftUI

struct SessionView: View {
    @EnvironmentObject var progressVM: ProgressViewModel
    @EnvironmentObject var notificationService: NotificationService
    @StateObject private var settings = SettingsStore()

    let meditation: Meditation
    @State private var vm: SessionViewModel!
    @State private var animateScale: Bool = false

    var body: some View {
        VStack(spacing: AppTheme.spacingLG) {
            Text(meditation.title)
                .font(.title2).bold()
                .padding(.top)

            Spacer()

            ZStack {
                Circle()
                    .fill(AppTheme.accent.opacity(0.2))
                    .frame(width: 220, height: 220)
                    .scaleEffect(animateScale ? 1.05 : 0.95)
                    .animation(.easeInOut(duration: 2).repeatForever(autoreverses: true), value: animateScale)
                VStack(spacing: 8) {
                    Text(labelForPhase(vm.phase))
                        .font(.title3)
                        .bold()
                    Text(TimeUtils.mmss(vm.totalRemaining))
                        .font(.title2)
                        .monospaced()
                }
            }

            HStack(spacing: AppTheme.spacingMD) {
                Button(action: { vm.isRunning ? vm.pause() : vm.start(); HapticsService.tap() }) {
                    Label(vm.isRunning ? "Pause" : "Start", systemImage: vm.isRunning ? "pause.fill" : "play.fill")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)

                Button(action: { vm.reset(); HapticsService.tap() }) {
                    Label("Reset", systemImage: "arrow.counterclockwise")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
            }
            .padding(.horizontal)

            Spacer()
        }
        .onAppear {
            vm = SessionViewModel(
                meditation: meditation,
                onPhaseChange: { if settings.hapticsEnabled { HapticsService.phaseChange() } },
                onCompleted: { progressVM.markTodayCompleted() }
            )
            animateScale = true
        }
        .padding()
        .navigationBarTitleDisplayMode(.inline)
    }

    private func labelForPhase(_ phase: SessionViewModel.Phase) -> String {
        switch phase {
        case .inhale: return "Inhale"
        case .holdTop: return "Hold"
        case .exhale: return "Exhale"
        case .holdBottom: return "Hold"
        case .finished: return "Finished"
        }
    }
}

#Preview {
    SessionView(meditation: SampleMeditations.boxBreathing)
        .environmentObject(ProgressViewModel())
        .environmentObject(NotificationService(settingsStore: SettingsStore()))
}