import AdventOfCode
import Foundation

struct Day1: AdventOfCodeSolver {
    let day = 1
    let bundle: Bundle = .module

    func solvePart1(_ input: String?) async throws -> String {
        solve(input, using: .orderedDescending)

    }

    func solvePart2(_ input: String?) async throws -> String {
        solve(input, using: .orderedAscending)
    }

    func solve(_ input: String?, using comparison: ComparisonResult) -> String {
        Counter(parse(input)).sorted(by: \.value, using: comparison).prefix(3).reduce(
            1, { $0 * $1.key.int! }
        ).string
    }

    func parse(_ input: String?) -> [Substring] {
        (input ?? getInput()).splitLines
    }
}
