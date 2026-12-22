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
