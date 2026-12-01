import Foundation

struct Post: Codable, Identifiable, Hashable {
    let id: Int
    let userId: Int
    let title: String
    let body: String
}

extension Post {
    static let sample = Post(id: 1, userId: 1, title: "Hello", body: "World")
}
