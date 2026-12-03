import SwiftUI

@main
struct XHSLiteApp: App {
    init() {
        // Apply the saved cache limit before any web view loads.
        CacheManager.applySavedLimit()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
