import SwiftUI

struct ContentView: View {
    @EnvironmentObject var callbackStore: CallbackStore

    var body: some View {
        NavigationView {
            List {
                Section("Test configuration") {
                    LabeledContent("Registered scheme", value: "com.googleusercontent.apps.850210933418-j31hvgpstr73m9hlbp7o8pnhonsbvrpd")
                    Text("This app is a local callback-routing test. It does not contact a server or exchange OAuth credentials.")
                        .font(.footnote)
                        .foregroundColor(.secondary)
                }

                Section("Last received callback") {
                    LabeledContent("Scheme", value: callbackStore.scheme)
                    LabeledContent("Host", value: callbackStore.host)
                    LabeledContent("Path", value: callbackStore.path)

                    if callbackStore.queryItems.isEmpty {
                        Text("No query parameters")
                            .foregroundColor(.secondary)
                    } else {
                        ForEach(Array(callbackStore.queryItems.enumerated()), id: \.offset) { _, item in
                            VStack(alignment: .leading, spacing: 4) {
                                Text(item.0).font(.headline)
                                Text(item.1.isEmpty ? "(empty)" : item.1)
                                    .font(.system(.footnote, design: .monospaced))
                                    .textSelection(.enabled)
                            }
                            .padding(.vertical, 3)
                        }
                    }
                }

                Section {
                    Button("Clear callback", role: .destructive) {
                        callbackStore.clear()
                    }
                }

                Section("Raw URL") {
                    Text(callbackStore.receivedURL)
                        .font(.system(.footnote, design: .monospaced))
                        .textSelection(.enabled)
                }
            }
            .navigationTitle("Scheme Test")
        }
    }
}
