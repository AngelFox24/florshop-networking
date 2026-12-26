import Foundation

#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

struct NetworkLogger {
    private static func isSensitiveHeader(_ name: String) -> Bool {
        let lowercased = name.lowercased()
        return ["authorization", "cookie", "token", "secret", "password", "api-key"]
            .contains { lowercased.contains($0) }
    }

    private static func redactedHeaders(_ headers: [String: String]) -> [String: String] {
        headers.reduce(into: [String: String]()) { result, item in
            result[item.key] = isSensitiveHeader(item.key) ? "<redacted>" : item.value
        }
    }

    static func logRequest(_ request: URLRequest, isDebug: Bool) {
        guard isDebug else { return }
        print("[NetworkLogger]-----------------------------------✅ ➡️ REQUEST ➡️ ✅------------------------------------")
        print("[NetworkLogger] METHOD:", "\(String(describing: request.httpMethod)),", "URL:", request.url?.absoluteString ?? "nil")
        
        if let headers = request.allHTTPHeaderFields {
            print("[NetworkLogger] HEADERS:", redactedHeaders(headers))
        }
        
        if let body = request.httpBody {
            print("[NetworkLogger] BODY: <redacted> (\(body.count) bytes)")
        }
        print("[NetworkLogger]-----------------------------------✅ ➡️ END REQUEST ➡️ ✅------------------------------------")
    }
    
    static func logResponse(data: Data?, response: URLResponse?, isDebug: Bool) {
        guard isDebug else { return }
        print("[NetworkLogger]-----------------------------------✅ ⬅️ RESPONSE ⬅️ ✅------------------------------------")
        
        if let http = response as? HTTPURLResponse {
            print("[NetworkLogger] STATUS:", http.statusCode)
            let headers = http.allHeaderFields.reduce(into: [String: String]()) { result, item in
                result[String(describing: item.key)] = String(describing: item.value)
            }
            print("[NetworkLogger] HEADERS:", redactedHeaders(headers))
        }
        
        if let data {
            print("[NetworkLogger] BODY: <redacted> (\(data.count) bytes)")
        }
        print("[NetworkLogger]-----------------------------------✅ ⬅️ END RESPONSE ⬅️ ✅------------------------------------")
    }
}
