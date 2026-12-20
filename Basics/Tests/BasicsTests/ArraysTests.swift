import Testing

@testable import Basics

@Test
func testUpdateFruits() {
    let input = ["strawberries", "limes", "tangerines"]

    let result = Arrays().updateFruits(fruits: input)

    #expect(result == ["strawberries", "grapes", "tangerines", "blueberries", "limes"])
    #expect(input == ["strawberries", "limes", "tangerines"])
}
