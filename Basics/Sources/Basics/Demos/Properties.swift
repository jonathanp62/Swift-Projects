// (#)Properties.swift  0.1.0   12/25/2026
// 
// MIT License
// 
// Copyright (c) 2026 Jonathan M. Parker
// 
// Permission is hereby granted, free of charge, to any person obtaining a copy
// of this software without restriction, including without limitation the rights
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
import Synchronization

/// Properties
struct Properties: Demo {
    /// Run the demo
    func demo() {
        self.readOnlyComputed()
        self.observers()
        self.lazyProperty()
        self.typeProperties()
        self.propertyWrapper()
    }

    /// Read-only computed properties
    private func readOnlyComputed() {
        var cuboid = Cuboid(width: 12, height: 4, depth: 9)

        print("Volume: \(cuboid.volume)")     // 432.0

        cuboid.width = 10

        print("Volume after resize: \(cuboid.volume)")    // 360.0
    }

    /// willSet and didSet property observers
    private func observers() {
        let counter = StepCounter()

        counter.steps = 100     // willSet fires, then didSet
        counter.steps = 250     // fires again — observers run on every set
    }

    /// lazy stored properties
    private func lazyProperty() {
        let manager = DataManager()

        print("Manager created — data not loaded yet")
        print(manager.data)     // "Loading data..." prints here, on first access
        print(manager.data)     // second access: no reload
    }

    /// static type properties
    private func typeProperties() {
        _ = AudioChannel()
        _ = AudioChannel()

        let created = AudioChannel.counter.withLock { $0 }

        print("Max channels: \(AudioChannel.maxChannels)")   // 8
        print("Channels created: \(created)")                // 2
    }

    /// Property wrappers
    private func propertyWrapper() {
        var rectangle = SmallRectangle(width: 5)

        print("Width: \(rectangle.width)")     // 5.0

        rectangle.width = -10

        print("After assigning -10: \(rectangle.width)")   // 0.0 — clamped by the wrapper
    }
}

/// A cuboid demonstrating a read-only computed property
struct Cuboid {
    var width: Double
    var height: Double
    var depth: Double

    /// Read-only computed property — the 'get { }' wrapper can be omitted
    var volume: Double {
        return self.width * self.height * self.depth
    }
}

/// A step counter demonstrating willSet and didSet observers. A class is used
/// so the demo can mutate through a 'let' binding — observers work on struct
/// stored properties too, but a struct would require a 'var' binding.
class StepCounter {
    var steps: Int = 0 {
        willSet {
            print("About to set steps to \(newValue)")
        }
        didSet {
            print("Steps went from \(oldValue) to \(self.steps)")
        }
    }
}

/// A data manager demonstrating a lazy stored property. On a struct, 'lazy'
/// makes the getter 'mutating' (first read writes the backing storage), so
/// it could only be read through a 'var' binding — a class avoids that.
class DataManager {
    /// Runs only on first access, not at init
    lazy var data: [String] = {
        print("Loading data...")
        return ["alpha", "beta", "gamma"]
    }()
}

/// An audio channel demonstrating static type properties
struct AudioChannel {
    /// A shared constant — immutable type properties are safe to access from anywhere
    static let maxChannels = 8

    /// Mutable shared state must be protected — Swift 6 rejects a bare 'static var'
    /// because nothing stops two threads writing it at once. Mutex provides the lock.
    static let counter = Mutex(0)

    init() {
        AudioChannel.counter.withLock { $0 += 1 }
    }
}

/// A property wrapper that clamps a Double to be non-negative
@propertyWrapper
struct NonNegative {
    private var value: Double

    init(wrappedValue: Double) {
        self.value = max(0, wrappedValue)
    }

    var wrappedValue: Double {
        get { self.value }
        set { self.value = max(0, newValue) }
    }
}

/// A shape whose width can never go negative
struct SmallRectangle {
    @NonNegative var width: Double
}
