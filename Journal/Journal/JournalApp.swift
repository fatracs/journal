import SwiftUI

@main
struct JournalApp: App {
    @StateObject private var store = JournalStore()

    var body: some Scene {
        WindowGroup {
            ContentView(store: store)
        }
    }
}
