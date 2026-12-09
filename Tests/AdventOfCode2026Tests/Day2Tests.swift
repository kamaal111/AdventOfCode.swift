//
//  Day2Tests.swift
//  AdventOfCode
//
//  Created by Kamaal M Farah on 12/08/26.
//

import Testing

@testable import AdventOfCode2026

private let day2 = Day2()

@Test func `Day 2 Part 1 Example 1`() async throws {
    let example = "obbvb"
    let solution = try await day2.solvePart1AsInt(example)

    #expect(solution == 16)
}

@Test func `Day 2 Part 1 Example 2`() async throws {
    let example = "roygbv"
    let solution = try await day2.solvePart1AsInt(example)

    #expect(solution == 11)
}

@Test func `Day 2 Part 1 Example 3`() async throws {
    let example = "vbgyor"
    let solution = try await day2.solvePart1AsInt(example)

    #expect(solution == 30)
}

@Test func `Day 2 Part 1 Example 4`() async throws {
    let example = "vvvvvv"
    let solution = try await day2.solvePart1AsInt(example)

    #expect(solution == 35)
}

@Test func `Day 2 Part 1`() async throws {
    let solution = try await day2.solvePart1AsInt(nil)

    #expect(solution != 47)
    #expect(solution == 3865)
}

@Test func `Day 2 Part 2 Example 1`() async throws {
    let example = "rybryb"
    let solution = try await day2.solvePart2AsInt(example)

    #expect(solution == 32)
}

@Test func `Day 2 Part 2 Example 2`() async throws {
    let example = "vrvbvg"
    let solution = try await day2.solvePart2AsInt(example)

    #expect(solution == 33)
}

@Test func `Day 2 Part 2 Example 3`() async throws {
    let example = "groovyyoyo"
    let solution = try await day2.solvePart2AsInt(example)

    #expect(solution == 55)
}

@Test func `Day 2 Part 2`() async throws {
    let solution = try await day2.solvePart2AsInt(nil)

    #expect(solution == 6271)
}
