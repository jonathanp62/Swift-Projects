// DemoTests.swift  0.1.0   12/30/2026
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

/// A demo that overrides the name requirement
private struct CustomNamedDemo: Demo {
    var name: String { "My Custom Demo" }

    func demo() {}
}

@Test
func nameDefaultsToConcreteTypeName() {
    #expect(Arrays().name == "Arrays")
    #expect(Ranges().name == "Ranges")
    #expect(ARC().name == "ARC")
}

@Test
func nameIsDynamicallyDispatchedThroughExistential() {
    let demo: any Demo = CustomNamedDemo()

    // name is a protocol requirement, so the conformer's override wins
    #expect(demo.name == "My Custom Demo")
}

@Test
func nameReflectsRuntimeTypeThroughExistential() {
    let demo: any Demo = SneakyDemo()

    // SneakyDemo doesn't implement name, so it gets the extension default,
    // and type(of:) still sees the concrete type at runtime
    #expect(demo.name == "SneakyDemo")
}

@Test
func titleUsesDefaultFormat() {
    #expect(Arrays().title() == "==========Running demo: Arrays==========")
}

@Test
func titleDispatchesNameDynamically() {
    let demo: any Demo = CustomNamedDemo()

    // title() is statically dispatched, but its self.name call is not —
    // name is a requirement, so the conformer's override is used
    #expect(demo.title() == "==========Running demo: My Custom Demo==========")
}

@Test
func concreteTitleShadowsExtensionTitle() {
    let concrete = SneakyDemo()

    #expect(concrete.title() == "A Sneaky Demo")
}

@Test
func extensionTitleWinsThroughExistential() {
    let boxed: any Demo = SneakyDemo()

    // title() is extension-only: statically dispatched, so the extension's
    // version runs even though SneakyDemo defined its own
    #expect(boxed.title() == "==========Running demo: SneakyDemo==========")
}

@Test
func sameInstanceDifferentTitleByStaticType() {
    let concrete = SneakyDemo()
    let boxed: any Demo = concrete

    #expect(concrete.title() != boxed.title())
}
