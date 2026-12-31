// (#)ARC.swift  0.1.0   12/29/2026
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

/// Automatic Reference Counting demonstrations.
///
/// ARC tracks strong references to class instances and frees them when the
/// count reaches zero. Structs and enums are value types — no ARC. The failure
/// mode to know is the retain cycle: two class instances holding strong
/// references to each other are never freed. weak and unowned break cycles.
/// Use weak when the reference can legitimately become nil (it is auto-nil'd
/// on deallocation); use unowned only when the referenced object is guaranteed
/// to outlive the referrer — accessing a dead unowned reference crashes.
struct ARC: Demo {
    /// Run the demo
    func demo() {
        self.strongReferences()
        self.retainCycle()
        self.weakReference()
        self.closureCapture()
    }

    /// Watch deinit run when the last strong reference drops
    private func strongReferences() {
        var ship: LeakyShip? = LeakyShip(name: "Serenity")  // count = 1
        var backup = ship                                   // count = 2

        ship = nil                                          // count = 1, no deinit

        print("backup still holds:", backup?.name ?? "gone")  // "Serenity"

        backup = nil                                        // count = 0, deinit prints
    }

    /// A strong reference cycle: pilot and ship hold each other, so neither
    /// is freed even after both variables are set to nil
    private func retainCycle() {
        print("Leaked pilot with strong cycle:", self.pilotLeaksWithStrongCycle())     // true
        print("Leaked ship with strong cycle:", self.shipLeaksWithStrongCycle())       // true
    }

    /// Returns true when the pilot leaks because of a strong reference cycle.
    /// A weak observer goes nil only when ARC frees the instance.
    ///
    /// - Returns: True if the pilot was leaked, false if it was freed
    internal func pilotLeaksWithStrongCycle() -> Bool {
        var pilot: LeakyPilot? = LeakyPilot(name: "Mal")
        var ship: LeakyShip? = LeakyShip(name: "Serenity")

        pilot?.ship = ship
        ship?.pilot = pilot

        weak let observer = pilot

        pilot = nil
        ship = nil

        return observer != nil      // Still alive — pilot and ship own each other
    }

    /// Returns true when the ship leaks because of a strong reference cycle
    ///
    /// - Returns: True if the ship was leaked, false if it was freed
    internal func shipLeaksWithStrongCycle() -> Bool {
        var pilot: LeakyPilot? = LeakyPilot(name: "Mal")
        var ship: LeakyShip? = LeakyShip(name: "Serenity")

        pilot?.ship = ship
        ship?.pilot = pilot

        weak let observer = ship

        pilot = nil
        ship = nil

        return observer != nil
    }

    /// Making one side of the relationship weak breaks the cycle;
    /// both instances are freed when their last strong references drop
    private func weakReference() {
        print("Freed pilot with weak reference:", self.pilotFreedWithWeakReference())  // true
        print("Freed ship with weak reference:", self.shipFreedWithWeakReference())   // true
    }

    /// Returns true when the pilot is freed because the ship's back-reference is weak
    ///
    /// - Returns: True if the pilot was freed, false if it leaked
    internal func pilotFreedWithWeakReference() -> Bool {
        var pilot: SafePilot? = SafePilot(name: "Mal")
        var ship: SafeShip? = SafeShip(name: "Serenity")

        pilot?.ship = ship
        ship?.pilot = pilot

        weak let observer = pilot

        pilot = nil
        ship = nil

        return observer == nil
    }

    /// Returns true when the ship is freed because the cycle is broken
    /// by a weak reference to the pilot in the SafeShip class
    ///
    /// - Returns: True if the ship was freed, false if it leaked
    internal func shipFreedWithWeakReference() -> Bool {
        var pilot: SafePilot? = SafePilot(name: "Mal")
        var ship: SafeShip? = SafeShip(name: "Serenity")

        pilot?.ship = ship   // ship strong count: 2  (var + pilot.ship)
        ship?.pilot = pilot  // pilot strong count: 1  (weak doesn't count)

        weak let observer = ship

        pilot = nil     // pilot count: 0 → deinit
                        // releasing pilot.ship → ship count: 1
        ship = nil      // ship count: 0 → deinit

        return observer == nil
    }

    /// A stored closure that captures self strongly is also a retain cycle:
    /// the instance owns the closure and the closure owns the instance
    private func closureCapture() {
        print("Leaked counter with strong capture:", self.counterLeaksWithStrongCapture())  // true
        print("Freed counter with [weak self]:", self.counterFreedWithWeakCapture())        // true
    }

    /// Returns true when a stored closure capturing self strongly leaks its owner
    ///
    /// - Returns: True if the counter was leaked, false if it was freed
    internal func counterLeaksWithStrongCapture() -> Bool {
        var counter: LeakyCounter? = LeakyCounter()
        _ = counter?.describe()     // Force the lazy closure to be created and called

        weak let observer = counter

        counter = nil

        return observer != nil
    }

    /// Returns true when [weak self] in a stored closure avoids the cycle
    ///
    /// - Returns: True if the counter was freed, false if it leaked
    internal func counterFreedWithWeakCapture() -> Bool {
        var counter: SafeCounter? = SafeCounter()
        let describe = counter?.describe    // Force the lazy closure to be just created

        weak let observer = counter

        print(describe?() ?? "counter is gone")     // Count is 0

        counter = nil

        print(describe?() ?? "counter is gone")     // Count is -1

        return observer == nil
    }
}

/// A pilot that strongly owns a ship
class LeakyPilot {
    /// Name of the pilot
    let name: String

    /// The ship the pilot owns
    var ship: LeakyShip?

    /// Initialize with a name
    /// - Parameter name: The name of the pilot
    init(name: String) { self.name = name }

    deinit { print("[deinit] LeakyPilot \(self.name) destroyed") }
}

/// A ship that strongly owns its pilot.
/// Strong + strong in both directions is the retain cycle.
class LeakyShip {
    /// Name of the ship
    let name: String

    /// The pilot of the ship
    var pilot: LeakyPilot?

    /// Initialize with a name
    /// - Parameter name: The name of the ship
    init(name: String) { self.name = name }

    deinit { print("[deinit] LeakyShip \(self.name) destroyed") }
}

/// A pilot that strongly owns a ship
class SafePilot {
    /// Name of the pilot
    let name: String

    /// The ship the pilot owns
    var ship: SafeShip?

    /// Initialize with a name
    /// - Parameter name: The name of the pilot
    init(name: String) { self.name = name }

    deinit { print("[deinit] SafePilot \(self.name) destroyed") }
}

/// A ship that weakly references its pilot.
/// Strong + weak breaks the retain cycle; pilot is auto-nil'd on deallocation.
class SafeShip {
    /// Name of the ship
    let name: String

    /// The pilot of the ship — weak, does not keep the pilot alive
    weak var pilot: SafePilot?

    /// Initialize with a name
    /// - Parameter name: The name of the ship
    init(name: String) { self.name = name }

    deinit { print("[deinit] SafeShip \(self.name) destroyed") }
}

/// A counter whose stored closure captures self strongly,
/// so the instance owns the closure and the closure owns the instance
class LeakyCounter {
    /// The count
    var count = 0

    /// A stored closure that captures self strongly
    lazy var describe: () -> String = {
        "Count is \(self.count)"
    }

    deinit { print("[deinit] LeakyCounter destroyed") }
}

/// A counter whose stored closure uses [weak self], avoiding the cycle
class SafeCounter {
    /// The count
    var count = 0

    /// A stored closure that captures self weakly.
    ///
    /// The [weak self] capture list tells the closure to hold self by a weak
    /// reference instead of the default strong one. That breaks the cycle:
    /// the instance owns the closure, but the closure no longer owns the
    /// instance, so ARC can still free the counter.
    ///
    /// Because the capture is weak, self inside the body becomes optional —
    /// it is automatically nil if the counter was deallocated before the
    /// closure runs. That is why the body uses optional chaining (self?.count)
    /// with ?? -1 as the fallback when self is gone.
    lazy var describe: () -> String = { [weak self] in
        "Count is \(self?.count ?? -1)"
    }

    deinit { print("[deinit] SafeCounter destroyed") }
}
