/// Arrays
struct Arrays: Demo {
    /// Run the demo
    func demo() {
        var fruits = ["strawberries", "limes", "tangerines"]

        // Replace 'limes' with 'grapes'
        fruits[1] = "grapes"

        // Add elements
        fruits.append("blueberries")
        fruits.append("limes")
        
        print(fruits)
    }
}
