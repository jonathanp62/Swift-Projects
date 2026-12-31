// (#)Basics.swift  0.1.0   12/25/2026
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

/// Demo of in-out parameters
struct InOutParameters: Demo {
    /// Run the demo
    func demo() {        
        var a = 1
        var b = 2
        
        print("Before swap: a = \(a), b = \(b)")
        self.swap(&a, &b)
        print("After swap: a = \(a), b = \(b)")

        var evens: [Int] = []

        self.collectEven(from: [1, 2, 3, 4], into: &evens)
        print("Even numbers: \(evens)")
        
        var removed = 0
        let clean = self.trim("  hi  ", removed: &removed)

        print("Cleaned: '\(clean)', removed: \(removed)")

        var i = 0
        
        print("Before incremented: i = \(i)")
        i.incremented()   // i is 1 — essentially calling incremented(&i)
        print("After incremented: i = \(i)")
    }

    /// Swap two integers
    /// - Parameters:
    ///   - a: First integer
    ///   - b: Second integer
    internal func swap(_ a: inout Int, _ b: inout Int) {
        let temp = a
        a = b
        b = temp
    }


    /// Collect even numbers from an array without returning a new array
    /// - Parameters:
    ///   - numbers: Array of integers
    ///   - result: Array to store even numbers
    internal func collectEven(from numbers: [Int], into result: inout [Int]) {
        for n in numbers where n.isMultiple(of: 2) {
            result.append(n)
        }
    }

    /// Trim whitespace from a string and return the count of removed characters
    /// by using multiple outputs
    /// - Parameters:
    ///   - s: String to trim
    ///   - removed: inout Int to store the count of removed characters
    /// - Returns: Trimmed string
    internal func trim(_ s: String, removed: inout Int) -> String {
        let trimmed = s.trimmingCharacters(in: .whitespaces)

        removed = s.count - trimmed.count

        return trimmed
    }
}

/// Using mutating func on a struct is syntactic sugar for self being
/// an in-out parameter
extension Int {
    mutating func incremented() { self += 1 }
}
