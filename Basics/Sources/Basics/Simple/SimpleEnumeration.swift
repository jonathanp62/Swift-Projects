//
//  SimpleEnumeration.swift
//  Learning
//
//  Created by Jonathan Parker on 12/1/26.
//

import Foundation

/// The simple enumeration
enum SimpleEnumeration: SimpleProtocol, Equatable {
    case pending
    case shipped(trackingNumber: String)
    case delivered
    
    var simpleDescription: String {
        switch self {
            case .pending:
                return "Your order is being processed."
            case .shipped(let trackingNumber):
                return "Your order has been shipped. Tracking #: \(trackingNumber)"
            case .delivered:
                return "Your order has been delivered."
        }
    }

    /// The adjust function that mutates the enumeration
    mutating func adjust() {
        switch self {
            case .pending:
                // Advance from pending to shipped (supplying a default or generated tracking #)
                self = .shipped(trackingNumber: "1Z999AA10123456784")
            case .shipped:
                // Advance from shipped to delivered
                self = .delivered
            case .delivered:
                break
        }
    }
}
