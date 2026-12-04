import Testing

@testable import AdventOfCode

// Make a copy of this file for every day to ensure the provided smoke tests
// pass.
struct Day02Tests {
    typealias TestDay = Day02

    // Smoke test data provided in the challenge question
    let testData1 = "obbvb"
    let testData2 = "roygbv"
    let testData3 = "vbgyor"
    let testData4 = "vvvvvv"

    @Test func testPart1() async throws {
        let challenge1 = TestDay(data: testData1)
        #expect(String(describing: challenge1.part1()) == "16")

        let challenge2 = TestDay(data: testData2)
        #expect(String(describing: challenge2.part1()) == "11")

        let challenge3 = TestDay(data: testData3)
        #expect(String(describing: challenge3.part1()) == "30")

        let challenge4 = TestDay(data: testData4)
        #expect(String(describing: challenge4.part1()) == "35")
    }

    @Test func testPart2() async throws {
        let challenge1 = TestDay(data: "rybryb")
        #expect(String(describing: challenge1.part2()) == "32")
        let challenge2 = TestDay(data: "vrvbvg")
        #expect(String(describing: challenge2.part2()) == "33")
        let challenge3 = TestDay(data: "groovyyoyo")
        #expect(String(describing: challenge3.part2()) == "55")
        let challenge4 = TestDay(data: "roygbvroygbvroygbv")
        #expect(String(describing: challenge4.part2()) == "103")
    }
}
