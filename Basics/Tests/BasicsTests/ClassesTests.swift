// ClassesTests.swift  0.1.0   12/22/2026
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

@Test
func shapeDefaultsToZeroSides() {
    #expect(Shape().numberOfSides == 0)
    #expect(Shape().simpleDescription() == "A shape with 0 sides")
}

@Test
func shapeDescribesNumberOfSides() {
    let shape = Shape()
    shape.numberOfSides = 7

    #expect(shape.simpleDescription() == "A shape with 7 sides")
}

@Test
func namedShapeHasNameAndInheritsSides() {
    let namedShape = NamedShape(name: "Rectangle")
    namedShape.numberOfSides = 4

    #expect(namedShape.name == "Rectangle")
    #expect(namedShape.simpleDescription() == "A shape with 4 sides")
}

@Test
func squareHasFourSidesAndComputesArea() {
    let square = Square(sideLength: 4.0, name: "Square")

    #expect(square.numberOfSides == 4)
    #expect(square.area() == 16.0)
    #expect(square.simpleDescription() == "A square with sides of length 4.0")
}

@Test
func circleHasZeroSidesAndComputesArea() {
    let circle = Circle(radius: 2.223, name: "Circle")

    #expect(circle.numberOfSides == 0)
    #expect(circle.name == "Circle")
    #expect(abs(circle.area() - 15.524899522431634) < 0.000001)
}

@Test
func equilateralTriangleHasThreeSides() {
    let triangle = EquilateralTriangle(sideLength: 3.1, name: "A triangle")

    #expect(triangle.numberOfSides == 3)
    #expect(triangle.name == "A triangle")
}

@Test
func equilateralTrianglePerimeterIsThreeTimesSideLength() {
    let triangle = EquilateralTriangle(sideLength: 3.1, name: "A triangle")

    #expect(abs(triangle.perimeter - 9.3) < 0.000001)
}

@Test
func equilateralTrianglePerimeterSetterUpdatesSideLength() {
    let triangle = EquilateralTriangle(sideLength: 3.1, name: "A triangle")

    triangle.perimeter = 9.9

    #expect(abs(triangle.sideLength - 3.3) < 0.000001)
}

@Test
func triangleAndSquareStartsWithMatchingSideLengths() {
    let shape = TriangleAndSquare(size: 10, name: "Another test shape")

    #expect(shape.square.sideLength == 10.0)
    #expect(shape.triangle.sideLength == 10.0)
}

@Test
func triangleAndSquareSettingSquareUpdatesTriangle() {
    let shape = TriangleAndSquare(size: 10, name: "Another test shape")

    shape.square = Square(sideLength: 50, name: "Larger square")

    #expect(shape.triangle.sideLength == 50.0)
}

@Test
func triangleAndSquareSettingTriangleUpdatesSquare() {
    let shape = TriangleAndSquare(size: 10, name: "Another test shape")

    shape.triangle = EquilateralTriangle(sideLength: 25, name: "Larger triangle")

    #expect(shape.square.sideLength == 25.0)
}
