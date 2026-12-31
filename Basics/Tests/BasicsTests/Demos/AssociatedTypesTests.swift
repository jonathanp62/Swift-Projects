// AssociatedTypesTests.swift  0.1.0   12/31/2026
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
func intStackAppendsAndCounts() {
    var stack = IntStack()

    #expect(stack.isEmpty())

    stack.append(1)
    stack.append(2)
    stack.append(3)

    #expect(stack.count == 3)
    #expect(!stack.isEmpty())
}

@Test
func intStackSubscriptReturnsItem() {
    var stack = IntStack()

    stack.append(10)
    stack.append(20)

    #expect(stack[0] == 10)
    #expect(stack[1] == 20)
}

@Test(arguments: [
    (1, true),
    (3, true),
    (4, false),
])
func intStackContainsItems(item: Int, expected: Bool) {
    var stack = IntStack()

    stack.append(1)
    stack.append(2)
    stack.append(3)

    // contains comes from the constrained Container extension
    #expect(stack.contains(item) == expected)
}

@Test
func genericStackAppendsAndCounts() {
    var stack = Stack<String>()

    stack.append("Hello")
    stack.append("World")

    #expect(stack.count == 2)
    #expect(stack[0] == "Hello")
    #expect(stack[1] == "World")
}

@Test
func genericStackWorksWithOtherElementTypes() {
    var stack = Stack<Double>()

    stack.append(1.5)
    stack.append(2.5)

    #expect(stack.count == 2)
    #expect(stack[1] == 2.5)
}

@Test(arguments: [
    ("World", true),
    ("Hello", false),
])
func stackIsTopChecksLastItem(item: String, expected: Bool) {
    var stack = Stack<String>()

    stack.append("Hello")
    stack.append("World")

    // isTop comes from the constrained Stack extension
    #expect(stack.isTop(item) == expected)
}

@Test(arguments: [
    ("Hello", true),
    ("World", false),
])
func stackIsBottomChecksFirstItem(item: String, expected: Bool) {
    var stack = Stack<String>()

    stack.append("Hello")
    stack.append("World")

    #expect(stack.isBottom(item) == expected)
}

@Test
func isTopAndIsBottomOnEmptyStackReturnFalse() {
    let stack = Stack<String>()

    #expect(!stack.isTop("anything"))
    #expect(!stack.isBottom("anything"))
}

@Test
func makeDefaultStackReturnsContainerWithTwoItems() {
    let stack = AssociatedTypes().makeDefaultStack()

    // Callers see only `some Container`, but count is still available
    #expect(stack.count == 2)
}

@Test(arguments: [
    (true, 1),
    (false, 1),
])
func makeFlexibleStackReturnsEitherContainer(
    useStrings: Bool,
    expected: Int
) {
    let stack = AssociatedTypes().makeFlexibleStack(useStrings: useStrings)

    // Either branch arrives as `any Container`; count works through the box
    #expect(stack.count == expected)
}

@Test
func existentialContainerExposesCountButNotItems() {
    let containers: [any Container] = [
        IntStack(),
        Stack<String>(),
        Stack<Double>(),
    ]

    // count is a requirement, so it works through `any Container`;
    // append(_:) can't be called because Item isn't pinned down
    #expect(containers.count == 3)
    #expect(containers.allSatisfy { $0.isEmpty() })
}
