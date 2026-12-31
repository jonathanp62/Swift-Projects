// ARCTests.swift  0.1.0   12/29/2026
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

import Testing

@testable import Basics

@Test
func strongReferenceKeepsInstanceAlive() {
    var ship: LeakyShip? = LeakyShip(name: "Serenity")
    weak let observer = ship

    ship = nil

    // Not part of a cycle, so ARC frees it immediately
    #expect(observer == nil)
}

@Test
func sharedReferenceDelaysDeallocation() {
    var ship: LeakyShip? = LeakyShip(name: "Serenity")
    weak let observer = ship
    var backup = ship
    var _ = backup  // Read backup to eliminate unused variable warning

    ship = nil
    #expect(observer != nil)    // Still alive — backup holds it

    backup = nil
    #expect(observer == nil)    // Last strong reference dropped
}

@Test
func strongCycleLeaksBothInstances() {
    #expect(ARC().pilotLeaksWithStrongCycle())
    #expect(ARC().shipLeaksWithStrongCycle())
}

@Test
func weakReferenceBreaksCycle() {
    #expect(ARC().pilotFreedWithWeakReference())
    #expect(ARC().shipFreedWithWeakReference())
}

@Test
func weakReferenceAutoNilsOnDeallocation() {
    var pilot: SafePilot? = SafePilot(name: "Mal")
    let ship = SafeShip(name: "Serenity")

    pilot?.ship = ship
    ship.pilot = pilot

    #expect(ship.pilot != nil)

    pilot = nil

    // ARC auto-nils weak references when the instance is freed
    #expect(ship.pilot == nil)
}

@Test
func strongSelfCaptureLeaksOwner() {
    #expect(ARC().counterLeaksWithStrongCapture())
}

@Test
func weakSelfCaptureFreesOwner() {
    #expect(ARC().counterFreedWithWeakCapture())
}

@Test
func safeCounterDescribesCount() {
    let counter = SafeCounter()

    #expect(counter.describe() == "Count is 0")
}
