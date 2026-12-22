// (#)Enumerations.swift  0.1.0   12/22/2026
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

/// Enumerations demo
struct Enumerations: Demo {
    /// Run the enumerations demo
    func demo() {
        self.ranks()
        self.suits()
        
        let kingOfHearts = Card(rank: .king, suit: .hearts)
        
        print(kingOfHearts.simpleDescription())
    }

    /// The ranks method
    private func ranks() {
        let ace = Rank.ace
        let aceRawValue = ace.rawValue
        
        print("\(ace): \(aceRawValue)")
        
        // Uses Swift's synthesized init?(rawValue:) failable initializer
        
        if let convertedRank = Rank(rawValue: 3) {
            print(convertedRank.simpleDescription())    // "3"
        }
        
        if let _ = Rank(rawValue: 99) {
            print("This should not print")
        } else {
            print("No 99 exists in a rank of cards")
        }
        
        let five = Rank.five
        let jack = Rank.jack
        
        let result = five.compare(to: jack)
        
        switch result {
            case .orderedAscending:
                print("Five is lower than Jack")
            case .orderedSame:
                print("Ranks are equal")
            case .orderedDescending:
                print("Five is higher than Jack")
        }
    }
    
    /// The suits method
    private func suits() {
        let hearts = Suit.hearts
        
        print(hearts.simpleDescription())
        print("The color of \(hearts.simpleDescription()) is \(hearts.color())")
    }
}
