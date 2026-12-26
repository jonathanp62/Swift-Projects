// InOutParametersTests.swift  0.1.0   12/26/2026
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
func swapExchangesValues() {
    var a = 1
    var b = 2

    InOutParameters().swap(&a, &b)

    #expect(a == 2)
    #expect(b == 1)
}

@Test
func collectEvenAccumulatesIntoResult() {
    var evens: [Int] = []

    InOutParameters().collectEven(from: [1, 2, 3, 4], into: &evens)
    #expect(evens == [2, 4])

    // inout accumulates — existing contents are kept, not reset
    InOutParameters().collectEven(from: [6, 7, 8], into: &evens)
    #expect(evens == [2, 4, 6, 8])
}

@Test(arguments: [
    ("  hi  ", "hi", 4),
    ("hello", "hello", 0),
    ("  x", "x", 2),
])
func trimReturnsTrimmedAndRemovedCount(input: String, expected: String, removedCount: Int) {
    var removed = -1

    let result = InOutParameters().trim(input, removed: &removed)

    #expect(result == expected)
    #expect(removed == removedCount)
}

@Test
func incrementedMutatesInPlace() {
    var i = 0

    i.incremented()
    #expect(i == 1)

    i.incremented()
    #expect(i == 2)
}
