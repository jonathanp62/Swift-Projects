// RangesTests.swift  0.1.0   12/26/2026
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

import Testing

@testable import Basics

@Test
func allReturnsWholeCollection() {
    let names = ["Alice", "Bob", "Carol"]

    #expect(Array(Ranges().all(strings: names)) == names)
}

@Test
func leftReturnsElementsThroughIndex() {
    let names = ["Alice", "Bob", "Carol"]

    #expect(Array(Ranges().left(strings: names)) == ["Alice", "Bob"])
}

@Test
func rightReturnsElementsFromIndexToEnd() {
    let names = ["Alice", "Bob", "Carol"]

    #expect(Array(Ranges().right(strings: names)) == ["Bob", "Carol"])
}

@Test(arguments: [
    (7, true),
    (1, true),
    (10, true),
    (0, false),
    (11, false),
])
func inRangeChecksMembership(value: Int, expected: Bool) {
    #expect(Ranges().inRange(1...10, value: value) == expected)
}

@Test
func isEmptyRangeCheck() {
    #expect(Ranges().isEmptyRange(0.0..<0.0))
    #expect(!Ranges().isEmptyRange(0.0..<1.0))
}

@Test
func sumClosedIncludesUpperBound() {
    #expect(Ranges().sumClosed(1...5) == 15)
    #expect(Ranges().sumClosed(3...3) == 3)
}

@Test(arguments: [
    (100, "A"),
    (90, "A"),
    (87, "B"),
    (75, "C"),
    (60, "D"),
    (59, "F"),
    (0, "F"),
])
func gradeMapsScoreToLetter(score: Int, expected: String) {
    #expect(Ranges().grade(score: score) == expected)
}

@Test
func rollStaysWithinSides() {
    for _ in 0..<20 {
        #expect((1...6).contains(Ranges().roll(sides: 6)))
    }
}

@Test
func indexedNamesPairsOffsetWithElement() {
    let result = Ranges().indexedNames(["Alice", "Bob", "Carol"])

    #expect(result.count == 3)
    #expect(result[0].offset == 0 && result[0].element == "Alice")
    #expect(result[2].offset == 2 && result[2].element == "Carol")
}

@Test
func boundsReturnsLowerAndUpper() {
    let (lower, upper) = Ranges().bounds(3...9)

    #expect(lower == 3)
    #expect(upper == 9)
}

@Test(arguments: [
    (1...5, 4...8, true),
    (1...5, 5...8, true),
    (1...5, 6...8, false),
])
func doOverlapChecksRanges(
    lhs: ClosedRange<Int>,
    rhs: ClosedRange<Int>,
    expected: Bool
) {
    #expect(Ranges().doOverlap(lhs, rhs) == expected)
}

@Test(arguments: [
    (1...100, 10...20, 10...20),
    (5...15, 10...20, 10...15),
    (30...40, 10...20, 20...20),
])
func clampedRangeFitsLimits(
    range: ClosedRange<Int>,
    limits: ClosedRange<Int>,
    expected: ClosedRange<Int>
) {
    #expect(Ranges().clampedRange(range, to: limits) == expected)
}

@Test
func evensStepsByTwo() {
    #expect(Ranges().evens(to: 10) == [0, 2, 4, 6, 8])
    #expect(Ranges().evens(to: 1) == [0])
    #expect(Ranges().evens(to: 0).isEmpty)
}

@Test
func countDownReachesZero() {
    #expect(Ranges().countDown(from: 5) == [5, 4, 3, 2, 1, 0])
    #expect(Ranges().countDown(from: 0) == [0])
}
