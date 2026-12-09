//
//  AdventOfCodeSolver.swift
//  AdventOfCode
//
//  Created by Kamaal M Farah on 11/26/25.
//

import Foundation

package protocol AdventOfCodeSolver: Sendable {
    var day: Int { get }
    var bundle: Bundle { get }

    func solvePart1(_ input: String?) async throws -> String
    func solvePart2(_ input: String?) async throws -> String
}

extension AdventOfCodeSolver {
    package func getInput() -> String {
        let url = bundle.url(forResource: "day\(day)", withExtension: "txt")!
        return try! String(contentsOf: url)
    }

    package func solvePart1AsInt(_ input: String?) async throws -> Int {
        let solution = try await solvePart1(input)

        return Int(solution) ?? 0
    }

    package func solvePart2AsInt(_ input: String?) async throws -> Int {
        let solution = try await solvePart2(input)

        return Int(solution) ?? 0
    }
}
