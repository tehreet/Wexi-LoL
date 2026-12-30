import XCTest
import RiftCore

final class ChampionSearchTests: XCTestCase {
    private let roster = [
        ChampionOption(id: "akali", name: "Akali"),
        ChampionOption(id: "kaisa", name: "Kai’Sa"),
        ChampionOption(id: "kayn", name: "Kayn"),
        ChampionOption(id: "missfortune", name: "厄运小姐"),
        ChampionOption(id: "jarvaniv", name: "Jarvan IV")
    ]

    func testAliasesAndLocalizedNames() {
        for query in [" MF ", "厄运", "Miss Fortune"] {
            XCTAssertEqual(ChampionSearch.results(for: query, in: roster), [roster[3]])
        }
        XCTAssertEqual(ChampionSearch.results(for: "J4", in: roster), [roster[4]])
        XCTAssertEqual(ChampionSearch.results(for: "Kai' Sa", in: roster), [roster[1]])
    }

    func testPrefixesBeforeSubstringsWithStableOrder() {
        XCTAssertEqual(ChampionSearch.results(for: "ka", in: roster), [roster[1], roster[2], roster[0]])
    }

    func testEmptyAndUnmatchedQueries() {
        XCTAssertEqual(ChampionSearch.results(for: "  — ", in: roster), roster)
        XCTAssertTrue(ChampionSearch.results(for: "xyz", in: roster).isEmpty)
    }
}
