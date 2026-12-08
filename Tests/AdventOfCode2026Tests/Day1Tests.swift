import Testing

@testable import AdventOfCode2026

private let day1 = Day1()

@Test func `Day 1 Part 1 Example 1`() async throws {

    let solution = try await day1.solvePart1AsInt(example)

    #expect(solution == 186276)
}

@Test func `Day 1 Part 1`() async throws {
    let solution = try await day1.solvePart1AsInt(nil)

    #expect(solution == 52_416_072)
}

@Test func `Day 1 Part 2 Example 1`() async throws {
    let solution = try await day1.solvePart2AsInt(example)

    #expect(solution == 193050)
}

@Test func `Day 1 Part 2`() async throws {
    let solution = try await day1.solvePart2AsInt(nil)

    #expect(solution == 21_901_376)
}

private let example = """
    57
    57
    55
    57
    76
    78
    57
    45
    43
    78
    43
    76
    43
    78
    57
    45
    57
    76
    43
    43
    76
    """
