//
//  Rank.swift
//  Learning
//
//  Created by Jonathan Parker on 11/28/26.
//

import Foundation

/// The rank enumeration
enum Rank: Int {
    case ace = 1
    case two, three, four, five, six, seven, eight, nine, ten
    case jack, queen, king
        
    /// The simpple description
    /// - Returns:  The simple description
    func simpleDescription() -> String {
        switch self {
        case .ace:
            return "ace"
        case .jack:
            return "jack"
        case .queen:
            return "queen"
        case .king:
            return "king"
        default:
            return String(self.rawValue)
        }
    }
}

/// This extensions allows a new initializer which allows the raw value to be assign as an ace
extension Rank {
    /// A failable initializer
    /// - Parameter cardNumber: The raw value of the card
    init?(cardNumber: Int) {
        if cardNumber == 14 {
            self = .ace
        } else if let rank = Rank(rawValue: cardNumber) {   // Use built-in failable initializer
            self = rank
        } else {
            return nil
        }
    }
    
    /// Compare this rank to another rank
    /// - Parameter other: The other Rank
    /// - Returns: A CompariosnResult
    func compare(to other: Rank) -> ComparisonResult {
        if self.rawValue < other.rawValue {
            return .orderedAscending   // -1
        } else if self.rawValue > other.rawValue {
            return .orderedDescending  // 1
        } else {
            return .orderedSame        // 0
        }
    }
}
