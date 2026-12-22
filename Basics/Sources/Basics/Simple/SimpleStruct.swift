//
//  SimpleStruct.swift
//  Learning
//
//  Created by Jonathan Parker on 12/1/26.
//

import Foundation

/// The simple structure
struct SimpleStruct: SimpleProtocol {
    var simpleDescription: String = "A simple structure"
    
    /// The adjust function that mutates the struct
    mutating func adjust() {
         simpleDescription += " (adjusted)"
    }
}
