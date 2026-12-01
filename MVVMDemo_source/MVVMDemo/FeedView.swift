import SwiftUI

struct FeedView: View {
    @StateObject private var vm: FeedViewModel

    init(service: PostService) {
        _vm = StateObject(wrappedValue: FeedViewModel(service: service))
    }

    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Posts")
                .searchable(text: $vm.searchText)
        }
        .task { await vm.load() }
    }

    @ViewBuilder private var content: some View {
        switch vm.state {
        case .idle, .loading:
            ProgressView()
        case .failed(let message):
            VStack {
                Text(message)
                Button("Retry", action: retry)
            }
        case .loaded(let posts):
            List(vm.filtered(posts)) { PostRow(post: $0) }
        }
    }

    private func retry() { Task { await vm.load() } }
}

struct PostRow: View {
    let post: Post
    var body: some View {
        VStack(alignment: .leading) {
            Text(post.title).font(.headline)
            Text(post.body).font(.subheadline).lineLimit(2)
        }
    }
}
