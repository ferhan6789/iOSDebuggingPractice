import Foundation

public struct Todo: Codable, Equatable {
    public let id: Int
    public let title: String
    public let completed: Bool
}

public enum NetError: Error { case badURL, badStatus(Int) }

public final class APIClient {
    private let session: URLSession
    public init(session: URLSession = .shared) { self.session = session }

    // BUGS: no status check, decoding on main, no malformed URL handling
    public func fetchTodo(id: Int) async throws -> Todo {
        let url = URL(string: "https://example.com/todos/\(id)")! // tests stub this
        let (data, _) = try await session.data(from: url)
        let todo = try JSONDecoder().decode(Todo.self, from: data)
        return todo
    }
}
