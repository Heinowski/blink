import Foundation

@MainActor
final class CallbackStore: ObservableObject {
    @Published var receivedURL: String = "No callback received yet."
    @Published var scheme: String = "-"
    @Published var host: String = "-"
    @Published var path: String = "-"
    @Published var queryItems: [(String, String)] = []

    func handle(_ url: URL) {
        receivedURL = url.absoluteString
        scheme = url.scheme ?? "-"
        host = url.host ?? "-"
        path = url.path.isEmpty ? "/" : url.path

        let components = URLComponents(url: url, resolvingAgainstBaseURL: false)
        queryItems = (components?.queryItems ?? []).map {
            ($0.name, $0.value ?? "")
        }
    }

    func clear() {
        receivedURL = "No callback received yet."
        scheme = "-"
        host = "-"
        path = "-"
        queryItems = []
    }
}
