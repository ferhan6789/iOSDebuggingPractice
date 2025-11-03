import XCTest
@testable import BuggyMemory

final class BuggyMemoryTests: XCTestCase {
    func testConsumerReceivesData() {
        let consumer = Consumer()
        let exp = expectation(description: "data received")
        DispatchQueue.global().asyncAfter(deadline: .now() + 0.2) {
            if consumer.lastData != nil { exp.fulfill() }
        }
        consumer.start()
        wait(for: [exp], timeout: 1.0)
        XCTAssertNotNil(consumer.lastData)
    }

    func testNoRetainCycleAfterUse() {
        weak var weakConsumer: Consumer?
        do {
            let consumer = Consumer()
            weakConsumer = consumer
            consumer.start()
        }
        let exp = expectation(description: "dealloc")
        DispatchQueue.global().asyncAfter(deadline: .now() + 0.5) {
            XCTAssertNil(weakConsumer)
            exp.fulfill()
        }
        wait(for: [exp], timeout: 1.0)
    }
}
