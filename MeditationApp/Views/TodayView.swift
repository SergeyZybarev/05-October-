import SwiftUI

struct TodayView: View {
    @EnvironmentObject var progressVM: ProgressViewModel

    private var recommended: Meditation { SampleMeditations.boxBreathing }

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: AppTheme.spacingLG) {
                GroupBox {
                    HStack(alignment: .center, spacing: AppTheme.spacingMD) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Recommended")
                                .font(.caption)
                                .foregroundStyle(AppTheme.textSecondary)
                            Text(recommended.title)
                                .font(.title2).bold()
                            Text(recommended.shortDescription)
                                .foregroundStyle(AppTheme.textSecondary)
                        }
                        Spacer()
                        Text(TimeUtils.mmss(recommended.durationSeconds))
                            .font(.headline)
                            .monospaced()
                    }
                    .frame(maxWidth: .infinity)
                }
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.cornerRadius))

                HStack(spacing: AppTheme.spacingLG) {
                    StatView(title: "Current Streak", value: "\(progressVM.currentStreakDays) d")
                    StatView(title: "Longest", value: "\(progressVM.longestStreakDays) d")
                }

                NavigationLink(destination: SessionView(meditation: recommended)) {
                    Text(progressVM.completedToday ? "Completed Today" : "Start")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(AppTheme.accent.opacity(progressVM.completedToday ? 0.3 : 1.0))
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: AppTheme.cornerRadius))
                }
                .disabled(progressVM.completedToday)

                Spacer()
            }
            .padding()
            .navigationTitle("Today")
            .onAppear { progressVM.refresh() }
        }
    }
}

private struct StatView: View {
    let title: String
    let value: String
    var body: some View {
        VStack(alignment: .leading) {
            Text(title).font(.caption).foregroundStyle(AppTheme.textSecondary)
            Text(value).font(.title2).bold()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(AppTheme.secondaryBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.cornerRadius))
    }
}

#Preview {
    TodayView()
        .environmentObject(ProgressViewModel())
}