// (#)SimpleEnumeration.swift  0.1.0   12/22/2026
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
