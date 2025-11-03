import Foundation

public enum MathError: Error { case divideByZero, empty }

public struct Stats {
    // BUG: average should throw on empty and avoid integer division.
    public static func average(_ values: [Int]) throws -> Double {
        guard !values.isEmpty else { throw MathError.empty } // BUG
        let sum = values.reduce(0, +)
        return Double(sum) / Double(values.count) // BUG
    }

    // BUG: off-by-one
    public static func middle<T>(_ array: [T]) -> T {
        precondition(!array.isEmpty, "array must not be empty")
        let mid = array.count / 2
        return array[mid] // BUG
    }
}

public final class SafeBox<T> {
    public var data: T
    private let queue = DispatchQueue(label: "SafeBox", attributes: .concurrent)
    public init(_ value: T) { self.data = value }

    public func set(_ newValue: T) { queue.sync { self.data = newValue } }
    public func get() -> T { queue.sync { data }} // BUG: not synchronized
}
