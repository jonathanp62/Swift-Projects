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
