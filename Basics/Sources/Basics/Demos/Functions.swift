// (#)Functions.swift  0.1.0   12/22/2026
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

/// Functions
struct Functions: Demo {
    /// Run the demo
    func demo() {
        print(self.greet("Jonathan", on: "Friday"))
        
        let statistics = self.calculateStatistics(scores: [5, 3, 100, 3, 9])
        
        print("Min: \(statistics.min); Max: \(statistics.max); Sum: \(statistics.sum)")
        print(self.getFifteen())
        
        let incrementer = self.makeIncrementer()
        
        print(incrementer(64))  // 65
        
        let numbers = [20, 19, 7, 12]
        
        print(self.hasAnyMatches(list: numbers, condition: self.lessThanTen)) // True
        print(self.multipleBy(number: 3, by: 4))    // Sadly the order of the parameters cannot be varied
    }

    /// Return a greeting to the person with today's lunch special
    /// - Parameters:
    ///   - person: The name of the person
    ///   - day: The day of the week
    /// - Returns: The greeting
    internal func greet(_ person: String, on day: String) -> String {
        // _ is the no argument label

        let lunchSpecial = self.getLunchSpecial(day: day)
        
        return "Hello \(person), today is \(day) and the lunch special is \(lunchSpecial)."
    }

    /// Return the lunch for the specified day of the week
    /// - Parameter day: The day of the week
    /// - Returns: The lunch special
    internal func getLunchSpecial(day: String) -> String {
        let special = switch day {
            case "Sunday":
                "Eggs and Bacon"
            case "Monday":
                "Turkey Burgers"
            case "Tuesday":
                "Salmon"
            case "Wednesday":
                "Spaghetti"
            case "Thursday":
                "Soup and Sandwich"
            case "Friday":
                "Fish and Chips"
            case "Saturday":
                "Emergency Pizza"
            default:
                "The day of the week is incorrect"
        }
        
        return special
    }

    /// Return a tuple of statistics for the given array of integers
    /// - Parameter scores: An array of integers
    /// - Returns: A tuple with the min, max, and sum of the specified integer array
    internal func calculateStatistics(scores: [Int]) -> (min: Int, max: Int, sum: Int) {
        guard let first = scores.first else {
            return (0, 0, 0)
        }

        var min = first
        var max = first
        var sum = 0


        for score in scores {
            if score > max {
                max = score
            } else if score < min {
                min = score
            }
            sum += score
        }

        return (min, max, sum)
    }

    /// Return fifteen and demonstrate a nested function
    internal func getFifteen() -> Int {
        var y = 10
        
        /// Add 5 to 'y'
        func add() {
            y += 5
        }
        
        add()
        
        return y
    }

    /// Return an incrementer function
    /// - Returns: A function that takes an Int and returns that value incremented by one
    internal func makeIncrementer() -> ((Int) -> Int) {
        /// A function that increments an integer value
        /// - Parameter number: The value
        /// - Returns: The function
        func addOne(number: Int) -> Int {
            return 1 + number
        }
        
        return addOne
    }
    
    /// Return true when the list of integers matches the condition function when it is applied
    /// - Parameters:
    ///   - list: A list of integers
    ///   - condition: The function that is applied to each number in the list
    /// - Returns: True if at least one number matches the condition
    internal func hasAnyMatches(list: [Int], condition: (Int) -> Bool) -> Bool {
        for item in list {
            if condition(item) {
                return true
            }
        }
        
        return false
    }
    
    /// Return true if the number is less than ten
    /// - Parameter number: A number
    /// - Returns: True if the number is less than ten
    internal func lessThanTen(number: Int) -> Bool {
        return number < 10
    }

    /// A multiplier function
    /// - Parameters:
    ///   - number: A number
    ///   - by: Another number
    /// - Returns: The product of the two numbers
    internal func multipleBy(number x: Int, by y: Int) -> Int {
        return x * y
    }
}
