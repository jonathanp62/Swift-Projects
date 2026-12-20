/// Arrays
struct Arrays: Demo {
    /// Run the demo
    func demo() {
        let fruits = self.updateFruits(fruits: ["strawberries", "limes", "tangerines"])
        
        print(fruits)
    }

    /// Update fruits array
    /// - Parameter fruits: The fruits array to update
    /// - Returns: The updated fruits array
    internal func updateFruits(fruits: [String]) -> [String] {
        var updatedFruits = fruits

        // Replace 'limes' with 'grapes'
        updatedFruits[1] = "grapes"

        // Add elements
        updatedFruits.append("blueberries")
        updatedFruits.append("limes")
        
        return updatedFruits
    }
}
