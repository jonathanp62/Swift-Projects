// (#)TypeCasting.swift  0.1.0   12/24/2026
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

/// Type casting
struct TypeCasting: Demo {
    /// Run the type casting demo
    func demo() {
        let shapes: [NamedShape] = [
            Circle(radius: 2, name: "Coin"),
            Square(sideLength: 3, name: "Tile"),
            EquilateralTriangle(sideLength: 4, name: "Sign"),
        ]

        for shape in shapes {
            print(self.identifyShape(shape))
            print(self.conditionalDowncast(shape))
        }

        print(self.forcedDowncast(Circle(radius: 12, name: "LP")))

        for line in self.describeAny() {
            print(line)
        }

        for line in self.describeAnyObject() {
            print(line)
        }
    }

    /// Identifies the type of shape and returns a descriptive string.
    /// - Parameter shape: The shape to identify.
    /// - Returns: A descriptive string.
    internal func identifyShape(_ shape: NamedShape) -> String {
        if shape is Circle {
            return "It's a circle and its name is \(shape.name)"
        } else if shape is Square {
            return "It's a square and its name is \(shape.name)"
        } else if shape is EquilateralTriangle {
            return "It's an equilateral triangle and its name is \(shape.name)"
        }

        return "Unknown shape"
    }

    /// Conditionally downcasts the shape to its specific type and returns a descriptive string.
    /// - Parameter shape: The shape to downcast.
    /// - Returns: A descriptive string.
    internal func conditionalDowncast(_ shape: NamedShape) -> String {
        if let circle = shape as? Circle {
            return "It's a circle with a radius of \(circle.radius) and area of \(circle.area())"
        } else if let square = shape as? Square {
            return "It's a square with a side length of \(square.sideLength) and area of \(square.area())"
        } else if let triangle = shape as? EquilateralTriangle {
            return "It's an equilateral triangle with a side length of \(triangle.sideLength) and a perimeter of \(triangle.perimeter)"
        }

        return "Unknown shape"
    }


    /// Forces a downcast to a specific type and returns a descriptive string.
    /// - Parameter shape: The shape to downcast.
    /// - Returns: A descriptive string.
    internal func forcedDowncast(_ shape: NamedShape) -> String {
        let circle = shape as! Circle

        return "It's an \(circle.name) with a radius of \(circle.radius) and area of \(circle.area())"
    }

    /// Stores values of any type in an Any collection and casts them back.
    /// - Returns: A descriptive string for each element.
    internal func describeAny() -> [String] {
        let things: [Any] = [
            Circle(radius: 1, name: "Button"),
            Square(sideLength: 2, name: "Coaster"),
            42,
            3.14,
            "hello",
        ]

        return things.map { thing in
            switch thing {
            case let circle as Circle:
                return "Circle named \(circle.name) with area \(circle.area())"
            case let square as Square:
                return "Square named \(square.name) with area \(square.area())"
            case let number as Int:
                return "An Int: \(number)"
            case let number as Double:
                return "A Double: \(number)"
            case let string as String:
                return "A String: \(string)"
            default:
                return "Something else"
            }
        }
    }

    /// Stores class instances in an AnyObject collection and casts them back.
    /// - Returns: A descriptive string for each element.
    internal func describeAnyObject() -> [String] {
        let objects: [AnyObject] = [
            Circle(radius: 1, name: "Button"),
            EquilateralTriangle(sideLength: 5, name: "Yield"),
        ]

        return objects.map { object in
            if let shape = object as? NamedShape {
                return "\(type(of: shape)) named \(shape.name)"
            }

            return "Not a shape"
        }
    }
}   
