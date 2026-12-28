// (#)Stride.swift  0.1.0   12/26/2026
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

/// Stride
struct Stride: Demo {
    /// Run the demo
    func demo() {
        self.printStride()
        self.printBounds()
        self.indexIntoRange()

        // Use the by() method on the range extension

        for i in (0..<10).by(2) {
            print(i) // 0, 2, 4, 6, 8
        }
    }

    /// Prints various stride operations
    private func printStride() {
        let numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

        for i in stride(from: 0, to: numbers.count, by: 2) {
            print(numbers[i]) // 1, 3, 5, 7, 9
        }

        for i in stride(from: numbers.count - 1, through: 0, by: -2) {
            print(numbers[i]) // 10, 8, 6, 4, 2
        }
    }

    /// Stride using a range's lower and upper bounds
    private func printBounds() {
        let halfOpen = 0..<10

        for i in stride(from: halfOpen.lowerBound, to: halfOpen.upperBound, by: 2) {
            print(i) // 0, 2, 4, 6, 8
        }

        let closed = 0...10

        for i in stride(from: closed.lowerBound, through: closed.upperBound, by: 2) {
            print(i) // 0, 2, 4, 6, 8, 10
        }
    }

    /// Stride through a range using an index
    private func indexIntoRange() {
        let items = ["a", "b", "c", "d", "e", "f"]
        let window = 1..<5

        // Step through a slice's indices
        for i in stride(from: window.lowerBound, to: window.upperBound, by: 2) {
            print(items[i]) // "b", "d"
        }
    }
}

/// A small extension that provides range syntax that
/// ties the step type to the range's own bound type
extension Range where Bound: Strideable, Bound.Stride: SignedInteger {
    /// A by function that returns a StrideTo iterator
    /// - Parameter step: The step size
    /// - Returns: A StrideTo iterator
    func by(_ step: Bound.Stride) -> StrideTo<Bound> {
        stride(from: lowerBound, to: upperBound, by: step)
    }
}
