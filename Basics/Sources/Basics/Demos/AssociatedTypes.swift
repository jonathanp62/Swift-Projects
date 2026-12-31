// (#)AssociatedTypes.swift  0.1.0   12/30/2026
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

/// Associated types demo
struct AssociatedTypes: Demo {
    func demo() {
        self.integerStack()
        self.elementStack()

        /// Mixing completely different types in one array.
        let mixedContainers: [any Container] = [
            IntStack(),
            Stack<String>(),
            Stack<Double>()
        ]

        print("Mixed containers: \(mixedContainers)")

        let defaultStack = self.makeDefaultStack()
        let flexibleStack = self.makeFlexibleStack(useStrings: true)

        // The append method does not work as the Item type is unknown

        print("Default stack: \(defaultStack)")
        print("Flexible stack: \(flexibleStack)")
    }

    /// Demonstrate integer stack
    internal func integerStack() {
        var integers = IntStack()

        integers.append(1)
        integers.append(2)
        integers.append(3)

        print("Integers: \(integers)")
        print("Count: \(integers.count)")
        print("First item: \(integers[0])")

        // Test the contains method
        print("Contains 1: \(integers.contains(1))")
        print("Contains 4: \(integers.contains(4))")
    }

    /// Demonstrate string stack
    internal func elementStack() {
        var strings = Stack<String>()

        strings.append("Hello")
        strings.append("World")

        print("Strings: \(strings)")
        print("Count: \(strings.count)")
        print("Second item: \(strings[1])")
        
        // Test the contains method
        print("Contains 'Hello': \(strings.contains("Hello"))")
        print("Contains 'Swift': \(strings.contains("Swift"))")

        // Test the isTop method
        print("Is top 'World': \(strings.isTop("World"))")
        print("Is top 'Hello': \(strings.isTop("Hello"))")

        // Test the isBottom method
        print("Is bottom 'Hello': \(strings.isBottom("Hello"))")
        print("Is bottom 'World': \(strings.isBottom("World"))")
    }

    /// The compiler knows this ALWAYS returns an `IntStack`, 
    /// even though the caller only sees `some Container`, an opaque type.
    /// - Returns: An `IntStack` with default values
    internal func makeDefaultStack() -> some Container {
        var stack = IntStack()

        stack.append(10)
        stack.append(20)

        return stack
    }

    /// Both return paths are wrapped in an `any Container` box.
    /// - Parameter useStrings: If true, returns a `Stack<String>`, otherwise returns an `IntStack`
    /// - Returns: A `Container` that wraps either a `Stack<String>` or an `IntStack`
    internal func makeFlexibleStack(useStrings: Bool) -> any Container {
        if useStrings {
            var s = Stack<String>()

            s.append("Hello")

            return s
        } else {
            var s = IntStack()

            s.append(42)

            return s
        }
    }
}

/// A container protocol with an associated type
protocol Container {
    associatedtype Item          // The conformer decides what Item is

    /// Append an item to the container
    mutating func append(_ item: Item)
    
    /// Get the count of items in the container
    var count: Int { get }
    
    /// Get an item at a specific index
    subscript(i: Int) -> Item { get }

    /// Return true if the container is empty
    func isEmpty() -> Bool
}

extension Container where Item: Equatable {
    func contains(_ item: Item) -> Bool {
        for i in 0..<count {
            if self[i] == item { return true }
        }
        return false
    }
}

/// The integer stack - A concrete conformer: Swift infers `Item == Int` from `append(_ item: Int)`
struct IntStack: Container {
    /// An array of integer items
    private var items: [Int] = []

    /// Append an integer item to the stack
    /// - Parameter item: The integer item to append
    mutating func append(_ item: Int) {
        items.append(item)
    }

    /// Get the count of items in the stack
    /// - Returns: The number of items in the stack
    var count: Int {
        items.count
    }

    /// Get an item at a specific index
    /// - Parameter i: The index of the item to get
    /// - Returns: The item at the specified index
    subscript(i: Int) -> Int {
        items[i]
    }

    /// Check if the stack is empty
    /// - Returns: True if the stack is empty, false otherwise
    func isEmpty() -> Bool {
        return count == 0
    }
}

/// A generic stack that conforms to the Container protocol
/// The associated type `Item` is inferred from the generic parameter `Element`
struct Stack<Element>: Container {
    private var items: [Element] = []

    /// Append an item to the stack
    /// - Parameter item: The item to append
    mutating func append(_ item: Element) {
        items.append(item)
    }

    /// Get the count of items in the stack
    /// - Returns: The number of items in the stack
    var count: Int {
        items.count
    }

    /// Get an item at a specific index
    /// - Parameter i: The index of the item to get
    /// - Returns: The item at the specified index
    subscript(i: Int) -> Element {
        items[i]
    }

    /// Check if the stack is empty
    /// - Returns: True if the stack is empty, false otherwise
    func isEmpty() -> Bool {
        return count == 0
    }
}

/// Extension for Stack with Equatable elements
extension Stack where Element: Equatable {    
    /// Check if the top item is equal to the given item
    /// - Parameter item: The item to compare with the top item
    /// - Returns: True if the top item is equal to the given item, false otherwise
    func isTop(_ item: Element) -> Bool {
        return !isEmpty() && self[count - 1] == item
    }

    /// Check if the bottom item is equal to the given item
    /// - Parameter item: The item to compare with the bottom item
    /// - Returns: True if the bottom item is equal to the given item, false otherwise
    func isBottom(_ item: Element) -> Bool {
        return !isEmpty() && self[0] == item
    }
}
