import Foundation

public final class ImageCache {
    public static let shared = ImageCache()
    private var store: [String: Data] = [:]
    private init() {}
    public func set(_ data: Data, for key: String) { store[key] = data }
    public func get(_ key: String) -> Data? { store[key] }
}

public final class Downloader {
    public var onData: ((Data) -> Void)?
    public func download(completion: @escaping (Data) -> Void) {
        DispatchQueue.global().asyncAfter(deadline: .now() + 0.1) {
            let data = Data(repeating: 1, count: 16)
            self.onData?(data)
            completion(data)
        }
    }
}

public final class Consumer {
    let downloader = Downloader()
    public var lastData: Data?
    public init() {
        downloader.onData = { data in
            self.lastData = data // BUG: retain cycle potential
        }
    }
    public func start() { downloader.download { data in ImageCache.shared.set(data, for: "k") } }
}
