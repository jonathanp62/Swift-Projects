import Testing

@testable import Figgy

@Test func parsesArgument() throws {
    let command = try Figgy.parse(["Hello"])

    #expect(command.message == "Hello")
    #expect(command.count == 1)
    #expect(command.uppercase == false)
}

@Test func parsesArgumentShortCount() throws {
    let command = try Figgy.parse(["Hello", "-c", "2"])

    #expect(command.message == "Hello")
    #expect(command.count == 2)
    #expect(command.uppercase == false)
}

@Test func parsesArguments() throws {
    let command = try Figgy.parse(["Hello", "--count", "3", "--uppercase"])

    #expect(command.message == "Hello")
    #expect(command.count == 3)
    #expect(command.uppercase == true)
}

@Test func rejectsMissingMessage() {
    #expect(throws: Error.self) {
        try Figgy.parse([])
    }
}

@Test func rejectsInvalidCount() {
    #expect(throws: Error.self) {
        try Figgy.parse(["Hello", "--count", "0"])
    }
}
