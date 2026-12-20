import SwiftUI
import Foundation

struct GitHubRelease: Codable {
    let tagName: String
    let name: String?
    let body: String?
    
    enum CodingKeys: String, CodingKey {
        case tagName = "tag_name"
        case name
        case body
    }
}


@MainActor
public class ReleaseFetcher: ObservableObject {
    @Published var version: String = ""
    @Published var extractedNote: String = "Nothing Here"
    @Published var errorMessage: String?
    
    public func fetchLatestRelease(owner: String, repo: String) async {
        var components = URLComponents()
        components.scheme = "https"
        components.host = "api." + "github.com"
        components.path = "/repos/\(owner)/\(repo)/releases/latest"
        
        guard let url = components.url else {
            return
        }
        
        var request = URLRequest(url: url)
        request.setValue("SwiftUI-VersionGetter", forHTTPHeaderField: "User-Agent")
        request.setValue("application/vnd.github+json", forHTTPHeaderField: "Accept")
        
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            
            if let httpResponse = response as? HTTPURLResponse {
                if httpResponse.statusCode != 200 {
                    let rawBody = String(data: data, encoding: .utf8) ?? ""
                    self.errorMessage = "HTTP \(httpResponse.statusCode)"
                    return
                }
            }
            
            let release = try JSONDecoder().decode(GitHubRelease.self, from: data)
            self.version = release.tagName
            self.extractedNote = extractTextAfterBackslash(from: release.body ?? "")
        } catch {
            self.errorMessage = "Error: \(error.localizedDescription)"
        }
    }
    
    public func extractTextAfterBackslash(from text: String) -> String {
        let parts = text.components(separatedBy: "\\")
        guard parts.count > 1 else {
            return "No '\\' delimiter found in release notes."
        }
        return parts[1]
            .replacingOccurrences(of: "-->", with: "")
            .trimmingCharacters(in: .whitespacesAndNewlines)
    }
}
