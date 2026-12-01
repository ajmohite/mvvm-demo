import Foundation

enum APIError: Error {
    case badStatus
    case decoding
}

protocol PostService {
    func fetchPosts() async throws -> [Post]
}

struct APIPostService: PostService {
    let url = URL(string: "https://jsonplaceholder.typicode.com/posts")!

    func fetchPosts() async throws -> [Post] {
        let (data, response) = try await URLSession.shared.data(from: url)
        guard (response as? HTTPURLResponse)?.statusCode == 200
        else { throw APIError.badStatus }
        return try JSONDecoder().decode([Post].self, from: data)
    }
}
