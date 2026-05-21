import SwiftUI
import ClerkKit

@main
struct ClerkQuickstartApp: App {

    init() {
        Clerk.configure(
            publishableKey: "pk_test_ZXZpZGVudC1mYWxjb24tNjQuY2xlcmsuYWNjb3VudHMuZGV2JA"
        )
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(Clerk.shared)
        }
    }
}
