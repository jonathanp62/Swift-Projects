// (#)Closures.swift  0.1.0   12/22/2026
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

/// Closures
struct Closures: Demo {
    /// Run the demo
    func demo() {
        self.basic()
        self.parametersAndReturn()
        self.passingToFunction()
        self.shorthandWithCollections()
        
        let numbers = Array(1...10)
        
        let mappedNumbers = numbers.map({ (number: Int) -> Int in
            var result: Int
            
            if number % 2 == 0 {
                result = number * 3
            } else {
                result = 0
            }
            
            return result
        })
        
        print(mappedNumbers)
    }

    /// A basic closure with no parameters
    private func basic() {
        let sayHello = {
            print("Hello from a closure")
        }
        
        sayHello()
    }
    
    /// A closure with parameters and a return value
    private func parametersAndReturn() {
        let add = { (a: Int, b: Int) -> Int in
            return a + b
        }
        
        print(add(5, 3))    // 8
    }
    
    
    /// Passing a closeure to a function
    private func passingToFunction() {
        func performAction(completion: () -> Void) {
            print("Working...")
            completion()
        }

        // Called using trailing closure syntax
        // The curly braced code is the completion parameter above
        
        performAction {
            print("Done!")
        }
    }

    /// Shorthand syntax with collections
    private func shorthandWithCollections() {
        let numbers = [1, 2, 3, 4]

        // Full syntax
        let doubledFull = numbers.map({ (number: Int) -> Int in
            return number * 2
        })

        // Shorthand trailing syntax (most common in Swift)
        let doubledShort = numbers.map { $0 * 2 }

        print(doubledFull)  // [2, 4, 6, 8]
        print(doubledShort) // [2, 4, 6, 8]
    }
}
