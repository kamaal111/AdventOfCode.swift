//
//  Day3.swift
//  AdventOfCode
//
//  Created by Kamaal M Farah on 12/11/26.
//

import AdventOfCode
import Foundation

struct Day3: AdventOfCodeSolver {
    typealias Forest = Matrix<Tile>

    let day = 3
    let bundle: Bundle = .module

    func solvePart1(_ input: String?) async throws -> String {
        let forest = parseInput(input)

        return forest.reduce(0) { result, start in result + findRightSquare(at: start, in: forest).count }.string
    }

    func solvePart2(_ input: String?) async throws -> String {
        let _ = parseInput(input)

        return ""
    }

    func findRightSquare(at startTree: Forest.Element, in forest: Forest) -> [[Forest.Element]] {
        guard startTree.value.isTree else { return [] }

        return forest.getRight(row: startTree.row, column: startTree.column, maxDistance: .max).compactMap { right in
            guard right.value.isTree else { return nil }

            let distance = right.column - startTree.column
            guard let down = forest.get(row: right.row + distance, column: right.column) else { return nil }
            guard down.value == .tree else { return nil }
            guard let left = forest.get(row: down.row, column: startTree.column) else { return nil }
            guard left.value == .tree else { return nil }

            return [startTree, right, down, left]

        }
    }

    private func parseInput(_ input: String?) -> Forest {
        let tiles = (input ?? getInput()).splitLines.map { $0.map { Tile(rawValue: $0.string)! } }
        let forest = Matrix(chunks: tiles)

        return forest
    }

    enum Tile: String, Hashable {
        case tree = "#"
        case ground = "."

        var isTree: Bool { self == .tree }
    }
}
