import Foundation
import SwiftDate
import XCTest

final class InclusiveDateEnumerationTests: XCTestCase {
    func testEnumerationIncludesExactEndForBothOverloads() {
        let start = Date(timeIntervalSinceReferenceDate: 100)
        let end = start.addingTimeInterval(2)
        let step = DateComponents(second: 1)
        let expected = [start, start.addingTimeInterval(1), end]
        XCTAssertEqual(Date.enumerateDates(from: start, to: end, increment: step), expected)
        XCTAssertEqual(Date.enumerateDates(from: start, to: end) { _ in step }, expected)
        XCTAssertEqual(Date.enumerateDates(from: start, to: start, increment: step), [start])
        XCTAssertTrue(Date.enumerateDates(from: end, to: start, increment: step).isEmpty)
    }
}
