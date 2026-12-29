// FunctionsTests.swift  0.1.0   12/22/2026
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
func greetIncludesLunchSpecial() {
    let greeting = Functions().greet("Jonathan", on: "Friday")

    #expect(greeting == "Hello Jonathan, today is Friday and the lunch special is Fish and Chips.")
}

@Test(arguments: [
    ("Sunday", "Eggs and Bacon"),
    ("Monday", "Turkey Burgers"),
    ("Tuesday", "Salmon"),
    ("Wednesday", "Spaghetti"),
    ("Thursday", "Soup and Sandwich"),
    ("Friday", "Fish and Chips"),
    ("Saturday", "Emergency Pizza"),
])
func lunchSpecial(day: String, expected: String) {
    #expect(Functions().getLunchSpecial(day: day) == expected)
}

@Test
func lunchSpecialForUnknownDay() {
    #expect(Functions().getLunchSpecial(day: "Funday") == "The day of the week is incorrect")
}

@Test
func calculateStatisticsReturnsZerosForEmptyArray() {
    let stats = Functions().calculateStatistics(scores: [])

    #expect(stats.min == 0)
    #expect(stats.max == 0)
    #expect(stats.sum == 0)
}

@Test
func calculateStatisticsReturnsMinMaxSum() {
    let stats = Functions().calculateStatistics(scores: [5, 3, 100, 3, 9])

    #expect(stats.min == 3)
    #expect(stats.max == 100)
    #expect(stats.sum == 120)
}

@Test
func getFifteenReturnsFifteen() {
    #expect(Functions().getFifteen() == 15)
}

@Test
func makeIncrementerIncrementsByOne() {
    let incrementer = Functions().makeIncrementer()

    #expect(incrementer(64) == 65)
    #expect(incrementer(-1) == 0)
}

@Test
func hasAnyMatches() {
    let functions = Functions()

    #expect(functions.hasAnyMatches(list: [20, 19, 7, 12], condition: functions.lessThanTen))
    #expect(!functions.hasAnyMatches(list: [20, 19, 15, 12], condition: functions.lessThanTen))
}

@Test(arguments: [(9, true), (10, false), (11, false)])
func lessThanTenCheck(number: Int, expected: Bool) {
    #expect(Functions().lessThanTen(number: number) == expected)
}

@Test(arguments: [(9, 2, 18), (0, 0, 0), (11, 10, 110)])
func multiplyByCheck(number: Int, by: Int, expected: Int) {
    #expect(Functions().multipleBy(number: number, by: by) == expected)
}
