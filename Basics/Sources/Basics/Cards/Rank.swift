// (#)Rank.swift    0.1.0   12/22/2026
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
