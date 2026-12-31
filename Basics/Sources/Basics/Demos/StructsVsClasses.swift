// (#)StructsVsClasses.swift  0.1.0   12/28/2026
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

// Default to struct: Use structs for data models, DTOs, configuration objects, and state. Because mutations are
// isolated to a single variable, structs eliminate accidental shared-state bugs—especially in concurrent or
// async/await code.
// Use class intentionally: Choose a class only when you specifically need shared mutable state across different
// parts of your app, reference identity (===), deinitializers (deinit), or Objective-C interoperability.

// ============================================================================
// CORE DIFFERENCES: STRUCT VS. CLASS
// ============================================================================
//
// 1. Assignment Behavior
//    - struct (Value):     Copies the data (each variable has its own copy).
//    - class (Reference):  Copies the reference (both point to one instance).
//
// 2. Memory Allocation
//    - struct (Value):     Typically stack-allocated (fast, no ARC overhead).
//    - class (Reference):  Always heap-allocated (managed by ARC).
//
// 3. Identity (===) vs. Equality (==)
//    - struct (Value):     No identity; supports value equality (==) only.
//    - class (Reference):  Has built-in identity (=== / !==) + optional (==).
//
// 4. Inheritance
//    - struct (Value):     Not supported (uses protocol composition instead).
//    - class (Reference):  Supports single inheritance.
//
// 5. Mutability with `let`
//    - struct (Value):     Entire instance and all properties are immutable.
//    - class (Reference):  Reference is constant; `var` properties can change.
//
// 6. Initializers
//    - struct (Value):     Auto-generates a memberwise `init` if none is written.
//    - class (Reference):  Requires explicit `init` if properties lack defaults.
//
// 7. Function parameters
//    - struct (Value):     Pass by value (copy), changes don't affect the original.
//    - class (Reference):  Pass by reference (same instance), changes affect the original.
// ============================================================================

/// Structs versus Classes
struct StructsVsClasses: Demo {
    /// Run the demo
    func demo() {
        self.classEqualityAndIdentity()
        self.structEquality()
        self.classHashing()
        self.copyOnWrite()
    }

    /// Class equality and identity demo
    internal func classEqualityAndIdentity() {
        let configA = ServerConfig(host: "localhost", name: "ServerA")
        let configB = configA // Both point to the same instance, copy reference
        let configC = ServerConfig(host: "localhost", name: "ServerC")
        
        print(configA === configB)          // True (same instance)
        print(configB == configA)           // True (same instance)
        print(configB !== configC)          // True (different instances)
        print(configA === configC)          // False (different instances in memory)
        print(configA == configC)           // False (same host but different names)
    }

    /// Struct equality demo
    internal func structEquality() {
        let configA = ComputerConfig(name: "MacBook")
        let configB = ComputerConfig(name: "Mac Mini")
        let configC = ComputerConfig(name: "MacBook")
        let configD = configB; // Copy value
        
        print(configA == configC) // True (same value)
        print(configA != configB) // True (different values)
        print(configB == configD) // True (same value)
    }

    /// Class hashing demo
    internal func classHashing() {
        let configA = ServerConfig(host: "localhost", name: "ServerA")
        let configB = ServerConfig(host: "localhost", name: "ServerB")
        let configC = ServerConfig(host: "localhost", name: "ServerA")

        print(configA.hashValue) // Hash value of configA
        print(configB.hashValue) // Hash value of configB
        print(configC.hashValue) // Hash value of configC

        var servers = Set<ServerConfig>()

        // Mutating the elements of the set after they've been stored breaks the hash table structure

        servers.insert(configA)
        servers.insert(configB)
        servers.insert(configC) // This will not be added to the set because it is equal to configA
        
        print(servers.count) // 2 (different hash values, configA and configC are equals and have the same hash)
    }


    /// Copy-on-write demo
    internal func copyOnWrite() {
        let boxA = CopyOnWriteBox("Initial Payload")
        var boxB = boxA // Both share the same StorageBox instance

        print(boxB.value) // Read-only: no copy triggered

        boxB.value = "Updated Payload" // Prints: "Shared reference detected..."

        print("boxB:", boxB.value) // "Updated Payload"

        boxB.value = "Updated Again"   // Prints: "Unique reference..."

        print("boxA:", boxA.value) // "Initial Payload"
        print("boxB:", boxB.value) // "Updated Again"
    }
}

/// Server configuration class used for identity and equality checks
class ServerConfig: Hashable {
    // Hashable inheritance requires implementing hash(into:) and == operator

    /// Host address
    var host: String

    /// Name of the server
    var name: String

    /// Initialize with host and name
    init(host: String, name: String) { 
        self.host = host 
        self.name = name 
    }

    /// Equality check
    /// - Parameters:
    ///   - lhs: Left hand side server config
    ///   - rhs: Right hand side server config
    /// - Returns: True if the server configs are equal
    static func == (lhs: ServerConfig, rhs: ServerConfig) -> Bool {
        // Optional fast path: if both point to the exact same memory address, they are equal
        if lhs === rhs { return true }
        
        return lhs.host == rhs.host && lhs.name == rhs.name
    }
    
    /// Hash function
    /// - Parameter hasher: Hasher to use
    func hash(into hasher: inout Hasher) {
        hasher.combine(host)
        hasher.combine(name)
    }
}

/// Computer configuration struct used for equality checks
struct ComputerConfig: Equatable {
    /// Name of the computer
    var name: String
}

/// Storage box for generic type
private final class StorageBox<T> {
    /// Value stored in the box
    var value: T
    
    /// Initialize with value
    /// - Parameter value: Value to store
    init(_ value: T) { self.value = value }
}

/// Copy-on-write box for generic type
struct CopyOnWriteBox<T> {
    /// Storage box for the value
    private var storage: StorageBox<T>

    /// Initialize with value
    /// - Parameter value: Value to store
    init(_ value: T) {
        self.storage = StorageBox(value)
    }

    /// Value stored in the box
    var value: T {
        get { storage.value }
        set {
            // Check if any other struct variable points to this StorageBox
            if !isKnownUniquelyReferenced(&storage) {
                print("Shared reference detected -> Copying new value to a new storage box")

                storage = StorageBox(newValue)
            } else {
                print("Unique reference -> Mutating new value in the same storage box")

                storage.value = newValue
            }
        }
    }
}
