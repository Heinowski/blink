import SwiftUI

@main
struct BlinkistSchemeTestApp: App {
    @StateObject private var callbackStore = CallbackStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(callbackStore)
                .onOpenURL { url in
                    callbackStore.handle(url)
                }
        }
    }
}
