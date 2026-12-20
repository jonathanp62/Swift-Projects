import Testing

@testable import Basics

@Test
func addOccupationAddsNewEntry() {
    let occupations = [
        "Malcolm": "Captain",
        "Kaylee": "Mechanic",
    ]

    let result = Dictionaries().addOccupation(occupations: occupations, name: "Jayne", occupation: "Public Relations")

    #expect(result == [
        "Malcolm": "Captain",
        "Kaylee": "Mechanic",
        "Jayne": "Public Relations",
    ])
    #expect(occupations == ["Malcolm": "Captain", "Kaylee": "Mechanic"])
}

@Test
func addOccupationOverwritesExistingEntry() {
    let result = Dictionaries().addOccupation(
        occupations: ["Malcolm": "Captain"],
        name: "Malcolm",
        occupation: "Cook"
    )

    #expect(result == ["Malcolm": "Cook"])
}

@Test
func addOccupationToEmptyDictionary() {
    let result = Dictionaries().addOccupation(occupations: [:], name: "Kaylee", occupation: "Mechanic")

    #expect(result == ["Kaylee": "Mechanic"])
}
