import Foundation

public struct Todo: Codable, Equatable {
    public let id: Int
    public let title: String
    public let completed: Bool
}

public enum NetError: Error {
    case badURL
    case badStatus(Int, Date?)
    case decodingError(underlying: Error)
    case transportError(underlying: Error)
    case timeout
    case cancelled
}

public final class APIClient {
    private let session: URLSession
    private let decoder: JSONDecoder
    private let requestTimeout: TimeInterval
    private let resourceTimeout: TimeInterval

    public init(
        session: URLSession? = .shared,
        requestTimeout: TimeInterval = 10,
        resourceTimeout: TimeInterval = 20,
        keyDecoding: JSONDecoder.KeyDecodingStrategy = .convertFromSnakeCase
    ) {
        // Configure URLSession
        let baseConfig: URLSessionConfiguration
        if let s = session {
            baseConfig = s.configuration
        } else {
            baseConfig = URLSessionConfiguration.ephemeral
        }
        baseConfig.timeoutIntervalForRequest = requestTimeout
        baseConfig.timeoutIntervalForResource = resourceTimeout
        self.session = session ?? URLSession(configuration: baseConfig)

        // Store timeouts
        self.requestTimeout = requestTimeout
        self.resourceTimeout = resourceTimeout

        // Configure decoder
        let jsonDecoder = JSONDecoder()
        jsonDecoder.keyDecodingStrategy = keyDecoding
        self.decoder = jsonDecoder
    }

    // Fetch a single todo and decode off the main actor
    public func fetchTodo(id: Int) async throws -> Todo {
        guard let url = URL(string: "https://example.com/todos/\(id)") else {
            throw NetError.badURL
        }

        do {
            let (data, response) = try await session.data(from: url)

            if let http = response as? HTTPURLResponse, http.statusCode != 200 {
                // Include Date header if available
                let dateHeader = (http.allHeaderFields["Date"] as? String).flatMap { HTTPURLResponse.dateFormatter.date(from: $0) }
                throw NetError.badStatus(http.statusCode, dateHeader)
            }

            // Decode off-main
            return try await Task.detached(priority: .userInitiated) { [decoder] in
                return try decoder.decode(Todo.self, from: data)
            }.value
        } catch is CancellationError {
            throw NetError.cancelled
        } catch let error as URLError {
            if error.code == .timedOut {
                throw NetError.timeout
            }
            throw NetError.transportError(underlying: error)
        } catch let error as DecodingError {
            throw NetError.decodingError(underlying: error)
        } catch {
            throw error
        }
    }
}

private extension HTTPURLResponse {
    // RFC 1123 date formatter for "Date" header.
    static let dateFormatter: DateFormatter = {
        let f = DateFormatter()
        f.locale = Locale(identifier: "en_US_POSIX")
        f.timeZone = TimeZone(secondsFromGMT: 0)
        f.dateFormat = "EEE, dd MMM yyyy HH:mm:ss z"
        return f
    }()
}
