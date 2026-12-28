// GenericsTests.swift  0.1.0   12/22/2026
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
func makeArrayRepeatsString() {
    let result = Generics().makeArray(repeating: "knock", numberOfTimes: 4)

    #expect(result == ["knock", "knock", "knock", "knock"])
}

@Test
func makeArrayRepeatsInt() {
    let result = Generics().makeArray(repeating: 64, numberOfTimes: 4)

    #expect(result == [64, 64, 64, 64])
}

@Test
func makeArrayWithZeroTimesReturnsEmpty() {
    let result = Generics().makeArray(repeating: "knock", numberOfTimes: 0)

    #expect(result.isEmpty)
}

@Test(arguments: [
    ([1, 2, 3], [3], true),
    ([1, 2, 3], [4], false),
    ([], [1], false),
])
func anyCommonElementsCheck(lhs: [Int], rhs: [Int], expected: Bool) {
    #expect(Generics().anyCommonElements(lhs, rhs) == expected)
}

@Test
func anyCommonElementsAcrossSequenceTypes() {
    #expect(Generics().anyCommonElements([1, 2, 3], Set([3, 4])))
    #expect(!Generics().anyCommonElements(Set([1, 2]), 5...10))
}

@Test
func commonElementsReturnsIntersection() {
    let result = Generics().commonElements(
        ["one", "two", "three", "four", "five"],
        ["two", "three", "four", "five", "six"]
    )

    #expect(result == ["two", "three", "four", "five"])
}

@Test
func commonElementsWithNoMatchReturnsEmpty() {
    let result = Generics().commonElements([1, 2, 3], [4, 5, 6])

    #expect(result.isEmpty)
}
