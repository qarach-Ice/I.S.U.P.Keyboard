
import SwiftUI

@main
struct UPKAncientHebrewApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("THE HOLY TONGUE")
                .font(.largeTitle.bold())

            Text("U.P.K. Ancient Hebrew")
                .font(.title2)

            Text("22 Letters")
                .font(.headline)

            Text("Open Settings to enable your keyboard.")
                .multilineTextAlignment(.center)
                .padding()

            Text("Settings → General → Keyboard → Keyboards")
                .font(.caption)
                .multilineTextAlignment(.center)
        }
        .padding()
    }
}
