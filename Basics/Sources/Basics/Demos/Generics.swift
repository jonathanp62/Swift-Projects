// (#)Generics.swift  0.1.0   12/22/2026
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

/// Generics
struct Generics: Demo {
    /// Run the demo
    func demo() {
        print(self.makeArray(repeating: "knock", numberOfTimes: 4))
        print(self.makeArray(repeating: 64, numberOfTimes: 4))
        print(self.anyCommonElements([1, 2, 3], [3]))    // True
        
        print(self.commonElements(
            ["one", "two", "three", "four", "five"],
            ["two", "three", "four", "five", "six"]
        ))
    }

    /// Make an array of elements
    /// - Parameters:
    ///   - element: The element of type T
    ///   - numberOfTimes: The number of elements to create
    /// - Returns: The array of elements
    internal func makeArray<T> (repeating element: T, numberOfTimes: Int) -> [T] {
        var result: [T] = []
        
        for _ in 0..<numberOfTimes {
            result.append(element)
        }
        
        return result
    }
    
    /// Return true if a sequence (Array, Set, Range) contains any elements
    /// in comon with another sequence. The two sequence must be of the
    /// same type (T.Element == U.Element) and Equatable (implements ==).
    /// - Parameters:
    ///   - lhs: The left hand sequence
    ///   - rhs: The right hand sequence
    /// - Returns: True if the left hand sequence contains any of the elements in the right hand sequence
    internal func anyCommonElements<T: Sequence, U: Sequence>(_ lhs: T, _ rhs: U) -> Bool
        where T.Element: Equatable, T.Element == U.Element {
            for lhsItem in lhs {
                for rhsItem in rhs {
                    if lhsItem == rhsItem {
                        return true
                    }
                }
            }
            
            return false
    }
    
    /// Return an array of elements that exist in both sequences.
    /// - Parameters:
    ///   - lhs: The left hand sequence
    ///   - rhs: The right hand sequence
    /// - Returns: The array of elements that exist in both sequences
    internal func commonElements<T: Sequence, U: Sequence>(_ lhs: T, _ rhs: U) -> [T.Element]
        where T.Element: Equatable, T.Element == U.Element {
            var commons: [T.Element] = []
            
            for lhsItem in lhs {
                for rhsItem in rhs {
                    if lhsItem == rhsItem {
                        commons.append(lhsItem)
                    }
                }
            }

            return commons
    }
}
