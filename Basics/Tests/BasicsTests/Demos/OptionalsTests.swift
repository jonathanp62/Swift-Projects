// OptionalsTests.swift  0.1.0   12/24/2026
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
