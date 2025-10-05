

import SwiftUI

@main
struct MiniPodApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .frame(minWidth: 440, idealWidth: 480, maxWidth: .infinity,
                       minHeight: 760, idealHeight: 820)
        }
    }
}
