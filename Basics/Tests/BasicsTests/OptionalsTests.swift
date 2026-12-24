import Foundation
import Testing

@testable import Basics

@Test(arguments: [
    (nil, "No string provided"),
    ("hello", "HELLO"),
])
func capitalize(input: String?, expected: String) {
    #expect(Optionals().capitalize(input) == expected)
}

@Test
func capitalizeWithDefaultReturnsDefaultForNil() {
    #expect(Optionals().capitalizeWithDefault(nil, default: "fallback") == "fallback")
    #expect(Optionals().capitalizeWithDefault("hello", default: "fallback") == "HELLO")
}

@Test
func capitalizeOrThrowReturnsCapitalized() throws {
    #expect(try Optionals().capitalizeOrThrow("hello") == "HELLO")
}

@Test
func capitalizeOrThrowThrowsForNil() {
    #expect {
        try Optionals().capitalizeOrThrow(nil)
    } throws: { error in
        let nsError = error as NSError
        return nsError.domain == "Optionals" && nsError.code == 1
    }
}

@Test(arguments: [
    (nil, "No string specified"),
    ("Hello", "Hello"),
])
func unwrapper(input: String?, expected: String) {
    #expect(Optionals().unwrapper(input) == expected)
}

@Test(arguments: [
    (nil, nil),
    ("jonathan", "JONATHAN"),
])
func mapToCapitalize(input: String?, expected: String?) {
    #expect(Optionals().mapToCapitalize(name: input) == expected)
}

@Test(arguments: [
    (nil, nil),
    ("notaurl", nil),
    ("https://www.google.com", "www.google.com"),
    ("https://www.google.com/search?q=swift", "www.google.com"),
])
func getHostFromURL(input: String?, expected: String?) {
    #expect(Optionals().getHostFromURL(input) == expected)
}

@Test(arguments: [
    (["1", "2", "3", nil, "4", "five"], [1, 2, 3, 4]),
    ([], []),
    ([nil, nil], []),
    (["a", "b"], []),
    (["1", "-2", "003"], [1, -2, 3]),
])
func stringsToInts(input: [String?], expected: [Int]) {
    #expect(Optionals().stringsToInts(input) == expected)
}
