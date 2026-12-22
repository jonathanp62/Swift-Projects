//
//  Structs.swift
//  Learning
//
//  Created by Jonathan Parker on 11/28/26.
//

import Foundation

struct Card {
    var rank: Rank
    var suit: Suit
    
    func simpleDescription() -> String {
        return "The \(rank.simpleDescription()) of \(suit.simpleDescription())"
    }
}
