import Foundation

final class LibraryViewModel: ObservableObject {
    @Published private(set) var meditations: [Meditation] = SampleMeditations.all
}