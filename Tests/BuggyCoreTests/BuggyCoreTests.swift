import XCTest
@testable import BuggyCore

final class BuggyCoreTests: XCTestCase {
    func testAverageThrowsOnEmpty() {
        XCTAssertThrowsError(try Stats.average([]))
    }

    func testAveragePrecision() throws {
        let avg = try Stats.average([1,2,3])
        XCTAssertEqual(avg, 2.0, accuracy: 0.0001)
    }

    func testMiddle() {
        XCTAssertEqual(Stats.middle([1,2,3]), 2)
    }
}
