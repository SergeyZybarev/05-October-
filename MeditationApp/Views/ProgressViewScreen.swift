import SwiftUI

struct ProgressViewScreen: View {
    @EnvironmentObject var progressVM: ProgressViewModel

    var body: some View {
        NavigationStack {
            VStack(spacing: AppTheme.spacingLG) {
                HStack(spacing: AppTheme.spacingLG) {
                    Stat(title: "Current Streak", value: "\(progressVM.currentStreakDays) d")
                    Stat(title: "Longest", value: "\(progressVM.longestStreakDays) d")
                }

                Button(action: { progressVM.markTodayCompleted() }) {
                    Text(progressVM.completedToday ? "Completed Today" : "Mark Today Complete")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(AppTheme.accent.opacity(progressVM.completedToday ? 0.3 : 1))
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: AppTheme.cornerRadius))
                }
                .disabled(progressVM.completedToday)

                Spacer()
            }
            .padding()
            .navigationTitle("Progress")
            .onAppear { progressVM.refresh() }
        }
    }

    private struct Stat: View {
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
}

#Preview {
    ProgressViewScreen()
        .environmentObject(ProgressViewModel())
}