// DictionariesTests.swift  0.1.0   12/22/2026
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
