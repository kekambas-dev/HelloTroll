import SwiftUI

@main
struct HelloTrollApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @State private var tapped = false

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "checkmark.seal.fill")
                .font(.system(size: 64))
                .foregroundStyle(.green)

            Text("Hello, TrollStore!")
                .font(.largeTitle.bold())

            Text(tapped ? "Running permanently via CoreTrust." : "Tap below to verify state.")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Button(tapped ? "Verified" : "Test Interaction") {
                withAnimation { tapped.toggle() }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}
