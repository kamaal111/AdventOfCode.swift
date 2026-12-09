//
//  Day2.swift
//  AdventOfCode
//
//  Created by Kamaal M Farah on 12/08/26.
//

import AdventOfCode
import Foundation

struct Day2: AdventOfCodeSolver {
    let day = 2
    let bundle: Bundle = .module

    let map = "roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv".map { $0 }

    func solvePart1(_ input: String?) async throws -> String {
        var instructions = parseInput(input).reversed().asArray()
        var steps = 0
        while !instructions.isEmpty {
            guard let instruction = instructions.popLast() else { break }
            guard let distance = travel(from: steps, to: instruction) else { break }

            steps += distance
        }

        return steps.string
    }

    func solvePart2(_ input: String?) async throws -> String {
        var instructions = parseInput(input).asArray()
        var steps = 0
        while !instructions.isEmpty {
            let instruction = instructions.enumerated()
                .compactMap { item -> (index: Int, distance: Int)? in
                    guard let distance = travel(from: steps, to: item.element) else { return nil }
                    return (item.offset, distance)
                }
                .sorted(by: \.distance, using: .orderedDescending)
                .first
            guard let (index, distance) = instruction else { break }

            instructions = instructions.removed(at: index)

            steps += distance
        }

        return steps.string
    }

    func travel(from index: Int, to instruction: Character) -> Int? {
        let nextChunk = map[(index % map.count)...] + map[...(index % map.count)]
        let result = nextChunk.enumerated()
            .first { $0.offset != 0 && $0.element == instruction }
        guard let result else { return nil }

        return result.offset
    }

    private func parseInput(_ input: String?) -> String {
        let input = input ?? getInput()

        return input
    }
}
