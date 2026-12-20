import XCTest
@testable import PoseWala

final class PoseLibraryTests: XCTestCase {

    func testLibrarySizeAndCoverage() {
        XCTAssertGreaterThan(PoseLibrary.all.count, 240)
        XCTAssertEqual(PoseLibrary.all.count, 500)
        XCTAssertEqual(PoseLibrary.all.filter { $0.audience == .men }.count, 220)
        XCTAssertEqual(PoseLibrary.all.filter { $0.audience == .women }.count, 220)
        XCTAssertEqual(PoseLibrary.all.filter { $0.audience == .couple }.count, 60)
        XCTAssertEqual(Set(PoseLibrary.all.map(\.id)).count, 500, "pose ids must be unique")
        for audience in Audience.allCases {
            XCTAssertTrue(PoseLibrary.all.contains { $0.audience == audience },
                          "missing \(audience)")
        }
        for vibe in Vibe.allCases {
            XCTAssertTrue(PoseLibrary.all.contains { $0.vibe == vibe }, "missing \(vibe)")
        }
    }

    func testAllJointsInBounds() {
        for pose in PoseLibrary.all {
            for figure in pose.figures {
                XCTAssertEqual(figure.count, Joint.allCases.count, pose.id)
                for (_, point) in figure {
                    XCTAssertTrue((0...1).contains(point.x), pose.id)
                    XCTAssertTrue((0...1).contains(point.y), pose.id)
                }
            }
        }
    }

    func testMatcherPerfectAndPoor() {
        let target = PoseLibrary.all[0].figures[0]
        XCTAssertEqual(PoseMatcher.score(target: target, detected: target), 100)
        // Same shape, shifted + scaled: still near-perfect.
        let shifted = target.mapValues {
            CGPoint(x: $0.x * 0.5 + 0.2, y: $0.y * 0.5 + 0.1)
        }
        XCTAssertGreaterThanOrEqual(PoseMatcher.score(target: target, detected: shifted), 95)
        // Arms-up pose vs relaxed pose should score clearly lower.
        let armsUp = PoseLibrary.all.first { $0.name.hasPrefix("Arms Up") }!.figures[0]
        XCTAssertLessThan(PoseMatcher.score(target: armsUp, detected: target), 85)
    }
}
