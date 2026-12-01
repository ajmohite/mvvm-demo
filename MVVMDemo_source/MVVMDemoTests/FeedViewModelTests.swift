import XCTest
@testable import MVVMDemo

struct MockService: PostService {
    var result: Result<[Post], Error>
    func fetchPosts() async throws -> [Post] { try result.get() }
}

@MainActor
final class FeedViewModelTests: XCTestCase {
    func testLoadSuccess() async {
        let mock = MockService(result: .success([.sample]))
        let vm = FeedViewModel(service: mock)
        await vm.load()
        guard case .loaded(let posts) = vm.state else {
            return XCTFail("Expected loaded")
        }
        XCTAssertEqual(posts.count, 1)
    }

    func testLoadFailure() async {
        let mock = MockService(result: .failure(APIError.decoding))
        let vm = FeedViewModel(service: mock)
        await vm.load()
        guard case .failed = vm.state else {
            return XCTFail("Expected failed")
        }
    }

    func testSearchFilters() {
        let vm = FeedViewModel(service: MockService(result: .success([])))
        vm.searchText = "hel"
        XCTAssertEqual(vm.filtered([.sample]).count, 1)
    }
}
