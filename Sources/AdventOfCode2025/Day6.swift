//
//  Day6.swift
//  AdventOfCode
//
//  Created by Kamaal M Farah on 12/06/25.
//

import AdventOfCode
import Foundation
import KamaalExtensions

struct Day6: AdventOfCodeSolver {
    let day = 6
    let bundle: Bundle = .module

    func solvePart1(_ input: String?) async throws -> String {
        let (numberRows, operations) = parseInput(input)

        return operations.enumerated()
            .map { i, operation in
                var numbers: [Int] = []
                for numberRow in numberRows {
                    numbers.append(numberRow[i].number)
                }
                return Formula(numbers: numbers, operation: operation)
            }
            .reduce(0) { result, formula in result + formula.calculate() }
            .string
    }

    func solvePart2(_ input: String?) async throws -> String {
        let (numberRows, operations) = parseInput(input)

        return operations.enumerated()
            .map { i, operation in
                let (minStart, maxEnd) = numberRows.reduce(
                    (minStart: Int.max, maxEnd: Int.min),
                    { result, numberRow in
                        (min(result.minStart, numberRow[i].startIndex), max(result.maxEnd, numberRow[i].endIndex))
                    })
                let numbers = (minStart...maxEnd).compactMap({ j -> [UInt8]? in
                    let column = numberRows.compactMap { numberRow -> UInt8? in
                        let char = numberRow[i].paddedChars[j]
                        guard char.isNumber else { return nil }
                        return char.asciiValue! - 48
                    }
                    assert(!column.isEmpty)

                    return column
                }).map { digits in digits.reduce(0) { $0 * 10 + Int($1) } }

                return Formula(numbers: numbers, operation: operation)
            }
            .reduce(0) { result, formula in result + formula.calculate() }
            .string
    }

    private func parseInput(_ input: String?) -> (numberRows: [[NumberItem]], operations: [Operations]) {
        let input = input ?? getInput()
        let lines = input.split(whereSeparator: \.isNewline)
        let columns = lines[0].split(whereSeparator: \.isWhitespace).count
        let lineArrays = lines.map { Array($0) }
        let maxLineLength = lineArrays.map { $0.count }.max() ?? 0

        let numberRows = lineArrays.compactMap { lineArray -> [NumberItem]? in
            var numbers: [NumberItem] = []
            numbers.reserveCapacity(columns)
            var i = 0
            var currentNumber = 0
            var startIdx = 0
            var isInNumber = false

            for (idx, char) in lineArray.enumerated() {
                if char.isNumber {
                    if !isInNumber {
                        startIdx = idx
                        currentNumber = 0
                        isInNumber = true
                    }
                    currentNumber = currentNumber * 10 + Int(char.asciiValue! - 48)
                } else if isInNumber {
                    let item = NumberItem(
                        number: currentNumber,
                        lineArray: lineArray,
                        startIndex: startIdx,
                        endIndex: idx - 1,
                        position: i,
                        maxLength: maxLineLength
                    )
                    numbers.append(item)
                    i += 1
                    isInNumber = false
                }
            }

            if isInNumber {
                let item = NumberItem(
                    number: currentNumber, lineArray: lineArray, startIndex: startIdx, endIndex: lineArray.count - 1,
                    position: i, maxLength: maxLineLength)
                numbers.append(item)
            }

            return numbers.isEmpty ? nil : numbers
        }

        let operations = lines.reversed()
            .first { !$0.trimmingByWhitespacesAndNewLines.isEmpty }!
            .split(whereSeparator: \.isWhitespace)
            .map(Operations.fromStringSubsequence)
        assert(!operations.isEmpty)
        assert(!numberRows.isEmpty)
        assert(operations.count == numberRows.first?.count)
        assert(numberRows.dropFirst().allSatisfy { $0.count == operations.count })

        return (numberRows, operations)
    }

    private struct NumberItem: Hashable {
        let number: Int
        let paddedChars: [Character]
        let startIndex: Int
        let endIndex: Int

        init(number: Int, lineArray: [Character], startIndex: Int, endIndex: Int, position: Int, maxLength: Int) {
            self.number = number
            self.startIndex = startIndex
            self.endIndex = endIndex

            var result = [Character](repeating: "x", count: maxLength)
            for i in startIndex...endIndex {
                result[i] = lineArray[i]
            }
            self.paddedChars = result
        }
    }

    private struct Formula {
        let numbers: [Int]
        let operation: Operations

        func calculate() -> Int {
            let start =
                switch operation {
                case .addition: 0
                case .multiplication: 1
                }
            return numbers.reduce(start) { result, number in
                switch operation {
                case .addition: result + number
                case .multiplication: result * number
                }
            }
        }
    }

    private enum Operations: Character {
        case addition = "+"
        case multiplication = "*"

        static func fromStringSubsequence(_ subsequence: Substring.SubSequence) -> Self {
            let char = Character(String(subsequence))
            return Operations(rawValue: char)!
        }
    }
}
