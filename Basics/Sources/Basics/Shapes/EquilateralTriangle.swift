// (#)EquilateralTriangle.swift  0.1.0   12/22/2026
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

/// The equilateral triangle class
class EquilateralTriangle: NamedShape {
    var sideLength: Double = 0.0
    
    /// The initializer
    /// - Parameters:
    ///   - sideLength: The length of each side
    ///   - name: The name of this eqilateral triangle
    init(sideLength: Double, name: String) {
        self.sideLength = sideLength
        super.init(name: name)
        super.numberOfSides = 3
    }
    
    /// The perimeter computed property
    var perimeter: Double {
        get {
            return 3.0 * self.sideLength
        }
        
        set {
            self.sideLength = newValue / 3.0
        }
    }
    
    /// Returns the simple description
    /// - Returns: The simple description
    override func simpleDescription() -> String {
        return "An equilateral triangle with sides of length \(sideLength)."
    }
}
