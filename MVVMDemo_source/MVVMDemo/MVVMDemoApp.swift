import SwiftUI

@main
struct MVVMDemoApp: App {
    var body: some Scene {
        WindowGroup {
            FeedView(service: APIPostService())
        }
    }
}
