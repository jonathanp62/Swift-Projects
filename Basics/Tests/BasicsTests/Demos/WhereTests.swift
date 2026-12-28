// WhereTests.swift  0.1.0   12/28/2026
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
func evensOnlyFiltersOddNumbers() {
    #expect(Where().evensOnly([1, 2, 3, 4, 5, 6, 7, 8, 9, 10]) == [2, 4, 6, 8, 10])
}

@Test
func evensOnlyOnEmptyArrayReturnsEmpty() {
    #expect(Where().evensOnly([]).isEmpty)
}

@Test
func evensOnlyWithNoEvensReturnsEmpty() {
    #expect(Where().evensOnly([1, 3, 5]).isEmpty)
}

@Test(arguments: [
    ((x: 0, y: 0), "At the origin"),
    ((x: 3, y: 3), "On the diagonal at 3"),
    ((x: -5, y: -5), "On the diagonal at -5"),
    ((x: 7, y: 2), "x (7) is greater than y (2)"),
    ((x: 2, y: 7), "x (2) is less than y (7)"),
])
func describeClassifiesPoint(point: (x: Int, y: Int), expected: String) {
    #expect(Where().describe(point: point) == expected)
}

@Test
func sumOfIntsSumsArray() {
    #expect(Where().sumOfInts([1, 2, 3, 4]) == 10)
}

@Test
func sumOfIntsWorksOnAnyIntSequence() {
    #expect(Where().sumOfInts(Set([1, 2, 3])) == 6)
    #expect(Where().sumOfInts(1...5) == 15)
}

@Test
func commaJoinedJoinsStrings() {
    #expect(["red", "green", "blue"].commaJoined() == "red, green, blue")
}

@Test
func commaJoinedOnEmptyReturnsEmpty() {
    #expect([String]().commaJoined() == "")
}

@Test
func commaJoinedWorksOnSet() {
    #expect(Set(["only"]).commaJoined() == "only")
}

@Test(arguments: [
    (PrinterError.onFire, "Fire emergency"),
    (PrinterError.noToner, "Non-fire printer error"),
    (PrinterError.outOfPaper, "Non-fire printer error"),
])
func classifyHandlesPrinterErrors(error: PrinterError, expected: String) {
    #expect(Where().classify(error: error) == expected)
}

@Test
func classifyHandlesNonPrinterError() {
    #expect(Where().classify(error: WhereError.somethingElse) == "Not a printer error")
}
