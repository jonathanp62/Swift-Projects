//
//  Suit.swift
//  Learning
//
//  Created by Jonathan Parker on 11/28/26.
//

import Foundation

/// The suit enumeration
enum Suit {
    case spades, hearts, diamonds, clubs

    /// The simple description
    /// - Returns: The simple description
    func simpleDescription() -> String {
        switch self {
            case .spades:
                return "spades"
            case .hearts:
                return "hearts"
            case .diamonds:
                return "diamonds"
            case .clubs:
                return "clubs"
        }
    }
    
    /// Return the color of the suit
    /// - Returns: The color of the suit
    func color() -> String {
        switch self {
            case .spades:
                return "black"
            case .hearts:
                return "red"
            case .diamonds:
                return "red"
            case .clubs:
                return "black"
        }
    }
}
