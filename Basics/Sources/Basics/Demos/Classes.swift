// (#)Classes.swift  0.1.0   12/22/2026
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

/// Classes demo
struct Classes: Demo {
    /// Run the classes demo
    func demo() {        
        self.shape()
        self.namedShape()
        self.square()
        self.circle()
        self.triangle()
        self.tringleAndSquare()
    }

    /// The shape function
    private func shape() {
        let shape = Shape()
        
        shape.numberOfSides = 7
        
        print(shape.simpleDescription())
    }
    
    /// The named shape function
    private func namedShape() {
        let namedShape = NamedShape(name: "Rectangle")
        
        namedShape.numberOfSides = 4
        
        print("\(namedShape.name): \(namedShape.simpleDescription())")
    }
    
    /// The square function
    private func square() {
        let square = Square(sideLength: 4.0, name: "Square")
        
        print("\(square.simpleDescription()) and an area of \(square.area())")
    }
    
    /// The circle function
    private func circle() {
        let circle = Circle(radius: 2.223, name: "Circle")
        
        print("\(circle.simpleDescription()) and an area of \(circle.area())")
    }
    
    /// The triangle
    private func triangle() {
        let triangle = EquilateralTriangle(sideLength: 3.1, name: "A triangle")
        
        print("\(triangle.name) with perimeter \(triangle.perimeter)")  // 9.3

        triangle.perimeter = 9.9
        
        print("\(triangle.name) now has a side length of \(triangle.sideLength)")  // 3.3000000000000003
    }
    
    /// The triangle and square
    private func tringleAndSquare() {
        let triangleAndSquare = TriangleAndSquare(size: 10, name: "Another test shape")
        
        print(triangleAndSquare.square.sideLength)      // 10.0
        print(triangleAndSquare.triangle.sideLength)    // 10.0

        // Change the internal square to a new, larger one
        
        triangleAndSquare.square = Square(sideLength: 50, name: "Larger square")
        
        print("The triangle now has a side length of \(triangleAndSquare.triangle.sideLength)")    // 50.0
    }
}
