// (#)ControlFlow.swift  0.1.0   12/22/2026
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

/// Control Flow
struct ControlFlow: Demo {
    /// Run the demo
    func demo() {
        self.scores()
        self.optionals()
        self.switches()
        self.forIn()
        self.whiles()
        self.ranges()
    }

    /// Score demonstration
    private func scores() {
        let individualScores = [75, 43, 103, 87, 12]
        var teamScore = 0
        
        for score in individualScores {
            if score > 50 {
                teamScore += 3
            } else {
                teamScore += 1
            }
        }
        
        print(teamScore)    // 11
        
        // Assign based on the outcome of the 'if'
        
        let scoreDecoration = if teamScore > 10 {
            "🎉"
        } else {
            ""
        }
        
        print("Score:", teamScore, scoreDecoration)
    }

    /// Optionals demonstration
    private func optionals() {
        let optionalString: String? = "Hello"
        
        print(optionalString == nil)    // false

        var optionalName: String? = "Jane Doe"
        var greeting = "Hello!"
        
        if let name = optionalName {
            greeting = "Hello, \(name)"
        }
        
        print(greeting)
        
        optionalName = nil
     
        if let name = optionalName {
            greeting = "Hello, \(name)"
        } else {
            greeting = "Hello!"
        }
        
        print(greeting)
    }

    private func switches() {
        let vegetable = "red pepper"
        
        switch vegetable {
            case "celery":
                print("Add some raisins and make ants on a log.")
            case "cucumber", "watercress":
                print("That would make a good tea sandwich.")
            case let x where x.hasSuffix("pepper"):
                print("Is it a spicy \(x)?")    // This prints
            default:
                print("Everything tastes good in soup.")
        }
    }

    /// For-in loop demonstration
    private func forIn() {
        let interestingNumbers = [
            "Prime": [2, 3, 5, 7, 11, 13],
            "Fibonacci": [1, 1, 2, 3, 5, 8],
            "Square": [1, 4, 9, 16, 25],
        ]
        
        var largest = 0
        
        // The _ repesents the key which is not handled here
        
        for (_, numbers) in interestingNumbers {
            for number in numbers {
                if number > largest {
                    largest = number
                }
            }
        }
        
        print(largest)  // 25
    }

    /// While loop demonstration
    private func whiles() {
        var n = 2
        
        while n < 100 {
            n *= 2
        }
        
        print(n)    // 128
        
        var m = 2
        
        repeat {
            m *= 2
        } while m < 100
        
        print(m)    // 128
    }
    
    /// Range demonstration
    private func ranges() {
        var total = 0
        
        for i in 0..<4 {
            total += i
        }
        
        print(total)    // 6
    }
}
