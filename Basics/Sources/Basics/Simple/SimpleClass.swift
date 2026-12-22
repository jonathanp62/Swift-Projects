//
//  SimpleClass.swift
//  Learning
//
//  Created by Jonathan Parker on 12/1/26.
//

import Foundation

/// The simple class
class SimpleClass: SimpleProtocol {
    var simpleDescription: String = "A very simple class."
    var anotherProperty: Int = 69105
    
    /// The adjust function that mutates the class
    func adjust() {
         simpleDescription += ": Now 100% adjusted."
    }
}
