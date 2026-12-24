// TypeCastingTests.swift  0.1.0   12/24/2026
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
func identifyShape() {
    let cases: [(NamedShape, String)] = [
        (Circle(radius: 2, name: "Coin"), "It's a circle and its name is Coin"),
        (Square(sideLength: 3, name: "Tile"), "It's a square and its name is Tile"),
        (EquilateralTriangle(sideLength: 4, name: "Sign"), "It's an equilateral triangle and its name is Sign"),
        (NamedShape(name: "Blob"), "Unknown shape"),
    ]

    for (shape, expected) in cases {
        #expect(TypeCasting().identifyShape(shape) == expected)
    }
}

@Test
func conditionalDowncast() {
    let cases: [(NamedShape, String)] = [
        (Circle(radius: 2, name: "Coin"), "It's a circle with a radius of 2.0 and area of 12.566370614359172"),
        (Square(sideLength: 3, name: "Tile"), "It's a square with a side length of 3.0 and area of 9.0"),
        (EquilateralTriangle(sideLength: 4, name: "Sign"), "It's an equilateral triangle with a side length of 4.0 and a perimeter of 12.0"),
        (NamedShape(name: "Blob"), "Unknown shape"),
    ]

    for (shape, expected) in cases {
        #expect(TypeCasting().conditionalDowncast(shape) == expected)
    }
}

@Test
func forcedDowncastSucceedsForCircle() {
    let result = TypeCasting().forcedDowncast(Circle(radius: 12, name: "LP"))

    #expect(result == "It's an LP with a radius of 12.0 and area of 452.3893421169302")
}

@Test
func describeAny() {
    #expect(TypeCasting().describeAny() == [
        "Circle named Button with area 3.141592653589793",
        "Square named Coaster with area 4.0",
        "An Int: 42",
        "A Double: 3.14",
        "A String: hello",
    ])
}

@Test
func describeAnyObject() {
    #expect(TypeCasting().describeAnyObject() == [
        "Circle named Button",
        "EquilateralTriangle named Yield",
    ])
}
