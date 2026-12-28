// (#)Ranges.swift  0.1.0   12/26/2026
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

/// Ranges
struct Ranges: Demo {
    /// Run the demo
    func demo() {
        self.printRanges()
        self.idioms()
    }

    /// Prints various range operations
    private func printRanges() {
        let names = ["Alice", "Bob", "Carol"]

        for i in 0..<names.count {
            print(names[i]) // Safe: stops at 2
        }

        let allNames = self.all(strings: names)   // ["Alice", "Bob", "Carol"]
        let leftSlice = self.left(strings: names) // ["Alice", "Bob"]
        let rightSlice = self.right(strings: names) // ["Bob", "Carol"]
        let inRange = self.inRange(1...10, value: 7) // True
        let empty = self.isEmptyRange(0.0..<0.0)   // True

        print(allNames)
        print(leftSlice)
        print(rightSlice)
        print(inRange)
        print(empty)        
    }

    /// Returns all elements from the array
    /// 
    /// - Parameter strings: The array of strings to slice
    /// - Returns: A subsequence containing all elements
    internal func all(strings: [String]) -> Array<String>.SubSequence {
        return strings[...]
    }

    /// Returns elements from the start up to but not including index 1
    /// 
    /// - Parameter strings: The array of strings to slice
    /// - Returns: A subsequence containing elements from index 0 to 1 (exclusive)
    internal func left(strings: [String]) -> Array<String>.SubSequence {
        return strings[...1]
    }

    /// Returns elements from index 1 to the end
    /// 
    /// - Parameter strings: The array of strings to slice
    /// - Returns: A subsequence containing elements from index 1 to the end
    internal func right(strings: [String]) -> Array<String>.SubSequence {
        return strings[1...]
    }

    /// Checks if a value is within a closed range
    /// 
    /// - Parameters:
    ///   - range: The closed range to check against
    ///   - value: The value to check
    /// - Returns: True if the value is within the range, false otherwise
    internal func inRange(_ range: ClosedRange<Int>, value: Int) -> Bool {
        return range.contains(value)
    }

    /// Checks if a range is empty
    ///
    /// - Parameter range: The range to check
    /// - Returns: True if the range is empty, false otherwise
    internal func isEmptyRange(_ range: Range<Double>) -> Bool {
        return range.isEmpty
    }

    /// Prints idiomatic range operations
    private func idioms() {
        // Sum over a closed range (the upper bound is included)

        print(self.sumClosed(1...5))    // 15

        // Pattern matching with ranges in a switch

        print(self.grade(score: 87))    // "B"

        // A random value inside a range

        print(self.roll(sides: 6))

        // Index and element at the same time

        print(self.indexedNames(["Alice", "Bob", "Carol"]))

        // Bounds and relationships between ranges

        print(self.bounds(3...9))               // (3, 9)
        print(self.doOverlap(1...5, 4...8))     // true
        print(self.clampedRange(1...100, to: 10...20))  // 10...20

        // stride() for stepped and downward iteration

        print(self.evens(to: 10))       // [0, 2, 4, 6, 8]
        print(self.countDown(from: 5))  // [5, 4, 3, 2, 1, 0]
    }

    /// Sums every value in a closed range, including the upper bound
    ///
    /// - Parameter range: The closed range to sum
    /// - Returns: The sum of every value in the range
    internal func sumClosed(_ range: ClosedRange<Int>) -> Int {
        var total = 0

        for i in range {
            total += i
        }

        return total
    }

    /// Maps a score to a letter grade using range pattern matching
    ///
    /// - Parameter score: The score between 0 and 100
    /// - Returns: The letter grade for the score
    internal func grade(score: Int) -> String {
        switch score {
            case 90...100:
                return "A"
            case 80..<90:
                return "B"
            case 70..<80:
                return "C"
            case 60..<70:
                return "D"
            default:
                return "F"
        }
    }

    /// Rolls a die with the given number of sides
    ///
    /// - Parameter sides: The number of sides on the die
    /// - Returns: A random value between 1 and the number of sides
    internal func roll(sides: Int) -> Int {
        return Int.random(in: 1...sides)
    }

    /// Pairs each element with its index
    ///
    /// - Parameter strings: The array of strings to enumerate
    /// - Returns: An array of (offset, element) tuples
    internal func indexedNames(_ strings: [String]) -> [(offset: Int, element: String)] {
        return Array(strings.enumerated())
    }

    /// Returns the bounds of a closed range
    ///
    /// - Parameter range: The closed range
    /// - Returns: A tuple with the lower and upper bounds
    internal func bounds(_ range: ClosedRange<Int>) -> (lower: Int, upper: Int) {
        return (range.lowerBound, range.upperBound)
    }

    /// Checks whether two closed ranges share any values
    ///
    /// - Parameters:
    ///   - lhs: The left hand range
    ///   - rhs: The right hand range
    /// - Returns: True if the ranges overlap, false otherwise
    internal func doOverlap(_ lhs: ClosedRange<Int>, _ rhs: ClosedRange<Int>) -> Bool {
        return lhs.overlaps(rhs)
    }

    /// Clamps a range to the bounds of another range
    ///
    /// - Parameters:
    ///   - range: The range to clamp
    ///   - limits: The range to clamp to
    /// - Returns: The clamped range
    internal func clampedRange(_ range: ClosedRange<Int>, to limits: ClosedRange<Int>) -> ClosedRange<Int> {
        return range.clamped(to: limits)
    }

    /// Returns every other value from zero up to (not including) the bound
    ///
    /// - Parameter bound: The upper bound, excluded from the result
    /// - Returns: The even values from zero to the bound
    internal func evens(to bound: Int) -> [Int] {
        return Array(stride(from: 0, to: bound, by: 2))
    }

    /// Returns the values counting down from the start to zero
    ///
    /// - Parameter start: The value to count down from
    /// - Returns: The values from start down to and including zero
    internal func countDown(from start: Int) -> [Int] {
        return Array(stride(from: start, through: 0, by: -1))
    }
}
