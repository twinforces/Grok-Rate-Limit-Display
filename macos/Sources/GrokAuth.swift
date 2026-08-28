import Foundation

/// App auth façade — OAuth tokens only ([OidcSession]).
final class GrokAuth {
    static let shared = GrokAuth()

    private init() {}

    var isSignedIn: Bool { OidcSession.shared.hasTokens }

    func clear() {
        OidcSession.shared.clear()
        // Remove leftover WebKit data from pre-OAuth builds
        Self.purgeLegacyWebKitData()
    }

    /// Call at launch so old cookie sessions never count as signed-in.
    func purgeLegacyArtifacts() {
        Self.purgeLegacyWebKitData()
    }

    private static func purgeLegacyWebKitData() {
        let fm = FileManager.default
        let home = fm.homeDirectoryForCurrentUser
        let ids = [
            Bundle.main.bundleIdentifier ?? "com.twinforces.grld",
            "com.blankspeaker.GRLD"
        ]
        var candidates: [URL] = []
        for id in ids {
            candidates.append(home.appendingPathComponent("Library/WebKit/\(id)"))
            candidates.append(home.appendingPathComponent("Library/HTTPStorages/\(id)"))
            candidates.append(home.appendingPathComponent("Library/HTTPStorages/\(id).binarycookies"))
            candidates.append(home.appendingPathComponent("Library/Caches/\(id)"))
        }
        for url in candidates {
            try? fm.removeItem(at: url)
        }
    }
}
