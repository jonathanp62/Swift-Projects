//
//  SimpleProtocol.swift
//  Learning
//
//  Created by Jonathan Parker on 12/1/26.
//

import Foundation

/// The simple protocol
protocol SimpleProtocol {
     var simpleDescription: String { get }
     mutating func adjust()
}
