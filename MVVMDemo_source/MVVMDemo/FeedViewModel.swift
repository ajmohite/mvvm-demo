import Foundation

enum LoadState {
    case idle
    case loading
    case loaded([Post])
    case failed(String)
}

@MainActor
final class FeedViewModel: ObservableObject {
    @Published private(set) var state: LoadState = .idle
    @Published var searchText = ""
    private let service: PostService

    init(service: PostService) { self.service = service }

    func load() async {
        state = .loading
        do { state = .loaded(try await service.fetchPosts()) }
        catch { state = .failed("Could not load posts") }
    }

    func filtered(_ posts: [Post]) -> [Post] {
        guard !searchText.isEmpty else { return posts }
        return posts.filter {
            $0.title.localizedCaseInsensitiveContains(searchText)
        }
    }
}
