// (#)SubscriptMethods.swift  0.1.0   12/25/2026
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

/// Subscript methods
struct SubscriptMethods: Demo {
    func demo() {       
        self.dailyTasks()
        self.timesTable()
    }

    /// Daily tasks
    internal func dailyTasks() {
        var myTasks = DailyTasks()

        print(myTasks[1])      // Prints "Write code"

        myTasks[1] = "Workout" // Updates the item at index 1

        print(myTasks[1])      // Prints "Workout"

        myTasks[5] = "Sleep"   // Adds a new item at index 5

        print("All tasks:")

        for task in myTasks {
            print(task)
        }
    }

    /// Times table
    internal func timesTable() {
        let threeTimesTable = TimesTable(multiplier: 3)

        print("The 5th multiple of 3 is \(threeTimesTable[5])")
    }
}

/// Daily tasks
struct DailyTasks {
    private var tasks = ["Walk dog", "Write code", "Read book", "Meditate", "Watch TV"]

    subscript(index: Int) -> String {
        get {
            return tasks[index]
        }

        set(newValue) {
            if index == tasks.count {
                tasks.append(newValue)
            } else {
                tasks[index] = newValue
            }
        }
    }
}

/// Iterate the daily tasks via the array's own iterator
extension DailyTasks: Sequence {
    func makeIterator() -> IndexingIterator<[String]> {
        return self.tasks.makeIterator()
    }
}

/// Times table
struct TimesTable {
    let multiplier: Int
    
    // If a subscript only needs to retrieve values and not modify them,
    // you can drop the get and set keywords altogether and write the return
    // logic directly inside the braces

    subscript(index: Int) -> Int {
        return multiplier * index
    }
}
