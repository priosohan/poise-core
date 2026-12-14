import XCTest
@testable import PoiseCore

final class PoiseCoreTests: XCTestCase {
    func testSyntheticAdultBMI() {
        let insight = PoiseInsights.body(for: .exampleProfile)
        XCTAssertNotNil(insight.bmi)
        XCTAssertEqual(insight.bmi!, 22.86, accuracy: 0.01)
        XCTAssertEqual(insight.category, "Within standard reference range")
        XCTAssertEqual(insight.confidence, .calculated)
    }

    func testMissingMeasurementsDoNotProduceGuess() {
        let insight = PoiseInsights.body(for: PersonProfile(name: "Alex"))
        XCTAssertNil(insight.bmi)
        XCTAssertEqual(insight.confidence, .notKnown)
    }

    func testImplausibleInputsDoNotProduceBMI() {
        let invalid = PersonProfile(name: "Alex", heightCm: 5, weightKg: 77)
        XCTAssertNil(PoiseInsights.body(for: invalid).bmi)
    }

    func testActivityUsesOnlyEventsInsideTimeWindow() {
        let now = Date(timeIntervalSince1970: 1_800_000_000)
        let data = PoiseData(profile: .exampleProfile, activities: [
            ActivityRecord(kind: .walk, minutes: 10, recordedAt: now.addingTimeInterval(-3600)),
            ActivityRecord(kind: .walk, minutes: 20, recordedAt: now.addingTimeInterval(-10 * 86400)),
            ActivityRecord(kind: .walk, minutes: 5, recordedAt: now.addingTimeInterval(3600))
        ])
        XCTAssertEqual(PoiseInsights.activityMinutes(in: data, duringLastDays: 7, now: now), 10)
    }

    func testRecordRoundTripsThroughJSON() throws {
        let data = PoiseData(profile: .exampleProfile, activities: [ActivityRecord(kind: .walk, minutes: 10)])
        let copy = try JSONDecoder().decode(PoiseData.self, from: JSONEncoder().encode(data))
        XCTAssertEqual(data, copy)
    }
}
