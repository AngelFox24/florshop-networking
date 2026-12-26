import Foundation

public struct HTTPError: Error, Sendable, Equatable {
    public let statusCode: Int
    public let rawBody: Data

    public init(statusCode: Int, rawBody: Data) {
        self.statusCode = statusCode
        self.rawBody = rawBody
    }
}

public enum NetworkError: LocalizedError {
    case badURL
    case invalidResponse
    case decodingFailed(any Error)
    case encodingFailed(any Error)
    
    public var errorDescription: String? {
        switch self {
        case .badURL:
            return "La URL proporcionada no es válida."
        case .invalidResponse:
            return "La respuesta del servidor no es válida."
        case .decodingFailed(let error):
            return "Falló la decodificación de datos: \(error.localizedDescription)"
        case .encodingFailed(let error):
            return "Falló la codificación de datos: \(error.localizedDescription)"
        }
    }
}
