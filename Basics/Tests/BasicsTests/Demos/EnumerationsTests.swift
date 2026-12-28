// EnumerationsTests.swift  0.1.0   12/22/2026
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

import Foundation
import Testing

@testable import Basics

@Test
func rankAceHasRawValueOne() {
    #expect(Rank.ace.rawValue == 1)
}

@Test
func rankRawValueInitializerReturnsRank() {
    #expect(Rank(rawValue: 3) == .three)
}

@Test
func rankRawValueInitializerReturnsNilForInvalidValue() {
    #expect(Rank(rawValue: 99) == nil)
}

@Test
func rankCardNumberInitializerMapsFourteenToAce() {
    #expect(Rank(cardNumber: 14) == .ace)
}

@Test
func rankCardNumberInitializerReturnsNilForInvalidValue() {
    #expect(Rank(cardNumber: 99) == nil)
}

@Test(arguments: [
    (Rank.ace, "ace"),
    (Rank.two, "2"),
    (Rank.five, "5"),
    (Rank.nine, "9"),
    (Rank.ten, "10"),
    (Rank.jack, "jack"),
    (Rank.queen, "queen"),
    (Rank.king, "king"),
])
func rankDescribesItself(rank: Rank, expected: String) {
    #expect(rank.simpleDescription() == expected)
}

@Test(arguments: [
    (Rank.five, Rank.jack, ComparisonResult.orderedAscending),
    (Rank.king, Rank.five, ComparisonResult.orderedDescending),
    (Rank.queen, Rank.queen, ComparisonResult.orderedSame),
])
func rankComparesToOtherRank(
    rank: Rank,
    other: Rank,
    expected: ComparisonResult
) {
    #expect(rank.compare(to: other) == expected)
}

@Test(arguments: [
    (Suit.spades, "spades"),
    (Suit.hearts, "hearts"),
    (Suit.diamonds, "diamonds"),
    (Suit.clubs, "clubs"),
])
func suitDescribesItself(suit: Suit, expected: String) {
    #expect(suit.simpleDescription() == expected)
}

@Test(arguments: [
    (Suit.spades, "black"),
    (Suit.hearts, "red"),
    (Suit.diamonds, "red"),
    (Suit.clubs, "black"),
])
func suitHasColor(suit: Suit, expected: String) {
    #expect(suit.color() == expected)
}

@Test
func cardDescribesItself() {
    let kingOfHearts = Card(rank: .king, suit: .hearts)

    #expect(kingOfHearts.simpleDescription() == "The king of hearts")
}
