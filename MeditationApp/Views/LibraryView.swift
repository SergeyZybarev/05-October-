import SwiftUI

struct LibraryView: View {
    @StateObject private var vm = LibraryViewModel()

    var body: some View {
        NavigationStack {
            List(vm.meditations) { meditation in
                NavigationLink(destination: SessionView(meditation: meditation)) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(meditation.title).font(.headline)
                        Text(meditation.shortDescription)
                            .font(.subheadline)
                            .foregroundStyle(AppTheme.textSecondary)
                    }
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Library")
        }
    }
}

#Preview {
    LibraryView()
}