import XCTest
@testable import BuggySwiftUI

final class BuggySwiftUITests: XCTestCase {
    func testCounterStartsAtZero() {
        let model = CounterModel()
        XCTAssertEqual(model.count, 0)
    }

    func testAutoIncrementIncreasesCount() {
        let model = CounterModel()
        model.startAutoIncrement()
        let exp = expectation(description: "increment")
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            XCTAssertGreaterThan(model.count, 0)
            exp.fulfill()
        }
        wait(for: [exp], timeout: 1.0)
    }
}
