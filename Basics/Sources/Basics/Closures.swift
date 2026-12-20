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
