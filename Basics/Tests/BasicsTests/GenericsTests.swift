import Testing

@testable import Basics

@Test
func makeArrayRepeatsString() {
    let result = Generics().makeArray(repeating: "knock", numberOfTimes: 4)

    #expect(result == ["knock", "knock", "knock", "knock"])
}

@Test
func makeArrayRepeatsInt() {
    let result = Generics().makeArray(repeating: 64, numberOfTimes: 4)

    #expect(result == [64, 64, 64, 64])
}

@Test
func makeArrayWithZeroTimesReturnsEmpty() {
    let result = Generics().makeArray(repeating: "knock", numberOfTimes: 0)

    #expect(result.isEmpty)
}

@Test(arguments: [
    ([1, 2, 3], [3], true),
    ([1, 2, 3], [4], false),
    ([], [1], false),
])
func anyCommonElementsCheck(lhs: [Int], rhs: [Int], expected: Bool) {
    #expect(Generics().anyCommonElements(lhs, rhs) == expected)
}

@Test
func anyCommonElementsAcrossSequenceTypes() {
    #expect(Generics().anyCommonElements([1, 2, 3], Set([3, 4])))
    #expect(!Generics().anyCommonElements(Set([1, 2]), 5...10))
}

@Test
func commonElementsReturnsIntersection() {
    let result = Generics().commonElements(
        ["one", "two", "three", "four", "five"],
        ["two", "three", "four", "five", "six"]
    )

    #expect(result == ["two", "three", "four", "five"])
}

@Test
func commonElementsWithNoMatchReturnsEmpty() {
    let result = Generics().commonElements([1, 2, 3], [4, 5, 6])

    #expect(result.isEmpty)
}
