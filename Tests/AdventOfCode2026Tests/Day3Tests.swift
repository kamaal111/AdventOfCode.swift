//
//  Day3Tests.swift
//  AdventOfCode
//
//  Created by Kamaal M Farah on 12/11/26.
//

import Testing

@testable import AdventOfCode2026

private let day3 = Day3()

@Test func `Day 3 Part 1 Example 1`() async throws {
    let example = """
        #...#
        .....
        .....
        .....
        #...#
        """
    let solution = try await day3.solvePart1AsInt(example)

    #expect(solution == 1)
}

@Test func `Day 3 Part 1 Example 2`() async throws {
    let example = """
        .#..#
        .....
        .....
        .#..#
        .....
        """
    let solution = try await day3.solvePart1AsInt(example)

    #expect(solution == 1)
}

@Test func `Day 3 Part 1 Example 3`() async throws {
    let example = """
        .....
        .....
        .##..
        .##..
        .....
        """
    let solution = try await day3.solvePart1AsInt(example)

    #expect(solution == 1)
}

@Test func `Day 3 Part 1 Example 4`() async throws {
    let example = """
        #.###
        .##.#
        ##.##
        .#.#.
        .##.#
        """
    let solution = try await day3.solvePart1AsInt(example)

    #expect(solution == 1)
}

@Test func `Day 3 Part 1 Example 5`() async throws {
    let example = """
        #..#
        .##.
        .##.
        #..#
        """
    let solution = try await day3.solvePart1AsInt(example)

    #expect(solution == 2)
}

@Test func `Day 3 Part 1 Example 6`() async throws {
    let example = """
        #...#
        .....
        ..#.#
        .....
        #.#.#
        """
    let solution = try await day3.solvePart1AsInt(example)

    #expect(solution == 2)
}

@Test func `Day 3 Part 1`() async throws {
    let solution = try await day3.solvePart1AsInt(nil)

    #expect(solution < 46784)
    #expect(solution < 24755)
    #expect(solution < 2481)
    #expect(solution == 329)
}

@Test func `Day 3 Part 2 Example 1`() async throws {
    let example = ""
    let solution = try await day3.solvePart2AsInt(example)

    #expect(solution == 0)
}

@Test func `Day 3 Part 2`() async throws {
    let solution = try await day3.solvePart2AsInt(nil)

    #expect(solution == 0)
}
