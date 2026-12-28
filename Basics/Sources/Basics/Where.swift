// (#)Where.swift  0.1.0   12/28/2026
//
// MIT License
//
// Copyright (c) 2026 Jonathan M. Parker
//
// Permission is hereby granted, free of charge, to any person obtaining a copy
// in the Software without restriction, including without limitation the rights
// to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
// copies of the Software, and to permit persons to whom the Software is
// furnished to do so, subject to the following conditions:
//
// The above copyright notice and this permission notice shall be included in all
// copies or substantial portions of the Software.
//
// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
// IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
// AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
// LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
// OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
// SOFTWARE.

/// The where clause demonstrations
struct Where: Demo {
    /// Run the demo
    func demo() {
        self.loopWhere()
        self.switchWhere()
        self.genericWhere()
        self.extensionWhere()
        self.catchWhere()
    }

    /// where on a for-in loop filters the elements being iterated
    private func loopWhere() {
        print(self.evensOnly(Array(1...10)))    // [2, 4, 6, 8, 10]
    }

    /// Returns only the even numbers, filtered with a where clause.
    /// The body only executes for elements where the condition is true.
    ///
    /// - Parameter numbers: The numbers to filter
    /// - Returns: The even numbers
    internal func evensOnly(_ numbers: [Int]) -> [Int] {
        var evens: [Int] = []

        for number in numbers where number.isMultiple(of: 2) {
            evens.append(number)
        }

        return evens
    }

    /// where on a switch case narrows when a case matches
    private func switchWhere() {
        print(self.describe(point: (0, 0)))     // Origin
        print(self.describe(point: (3, 3)))     // On the diagonal
        print(self.describe(point: (7, 2)))     // x is greater
        print(self.describe(point: (2, 7)))     // x is less
    }

    /// Describes a point using switch cases narrowed by where clauses.
    /// The case only matches when the pattern AND the condition are true.
    ///
    /// - Parameter point: The (x, y) point to describe
    /// - Returns: The description of the point
    internal func describe(point: (x: Int, y: Int)) -> String {
        switch point {
            case (0, 0):
                return "At the origin"
            case let (x, y) where x == y:
                return "On the diagonal at \(x)"
            case let (x, y) where x > y:
                return "x (\(x)) is greater than y (\(y))"
            case let (x, y):
                return "x (\(x)) is less than y (\(y))"
        }
    }

    /// where on a generic signature constrains the associated types
    private func genericWhere() {
        print(self.sumOfInts([1, 2, 3, 4]))     // 10
    }

    /// Sums a sequence whose elements are Ints. The where clause requires
    /// the sequence's Element to be Int, so this can't be called on strings.
    ///
    /// - Parameter numbers: The sequence of integers to sum
    /// - Returns: The sum of the elements
    internal func sumOfInts<S: Sequence>(_ numbers: S) -> Int where S.Element == Int {
        return numbers.reduce(0, +)
    }

    /// where on an extension adds members only for matching elements
    private func extensionWhere() {
        print(["red", "green", "blue"].commaJoined()) // red, green, blue
    }

    /// where on a catch clause filters which errors the clause handles.
    /// The catch only runs when the cast AND the condition succeed.
    private func catchWhere() {
        print(self.classify(error: PrinterError.onFire))
        print(self.classify(error: PrinterError.noToner))
        print(self.classify(error: WhereError.somethingElse))
    }

    /// Classifies an error using catch clauses narrowed by where
    ///
    /// - Parameter error: The error to classify
    /// - Returns: The description of the error
    internal func classify(error: Error) -> String {
        do {
            throw error
        } catch let printerError as PrinterError where printerError == .onFire {
            return "Fire emergency"
        } catch let printerError as PrinterError {
            return "Non-fire printer error"
        } catch {
            return "Not a printer error"
        }
    }
}

/// A simple error for demonstrating catch clauses
enum WhereError: Error {
    case somethingElse
}

/// where on an extension makes commaJoined available only on
/// sequences of strings, not on every sequence
extension Sequence where Element == String {
    /// Joins all elements with commas
    ///
    /// - Returns: The elements joined with ", "
    func commaJoined() -> String {
        return self.joined(separator: ", ")
    }
}
