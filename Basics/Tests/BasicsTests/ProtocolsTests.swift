// ProtocolsTests.swift  0.1.0   12/22/2026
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
func simpleClassHasDefaultDescription() {
    #expect(SimpleClass().simpleDescription == "A very simple class.")
}

@Test
func simpleClassAdjustAppendsToDescription() {
    let simple = SimpleClass()

    simple.adjust()

    #expect(simple.simpleDescription == "A very simple class.: Now 100% adjusted.")
}

@Test
func simpleStructHasDefaultDescription() {
    #expect(SimpleStruct().simpleDescription == "A simple structure")
}

@Test
func simpleStructAdjustAppendsToDescription() {
    var simple = SimpleStruct()

    simple.adjust()

    #expect(simple.simpleDescription == "A simple structure (adjusted)")
}

@Test
func simpleStructCopiesAreIndependent() {
    var original = SimpleStruct()
    let copy = original

    original.adjust()

    #expect(original.simpleDescription == "A simple structure (adjusted)")
    #expect(copy.simpleDescription == "A simple structure")
}

@Test(arguments: [
    (SimpleEnumeration.pending, "Your order is being processed."),
    (SimpleEnumeration.shipped(trackingNumber: "1Z999AA10123456784"),
     "Your order has been shipped. Tracking #: 1Z999AA10123456784"),
    (SimpleEnumeration.delivered, "Your order has been delivered."),
])
func simpleEnumerationDescribesState(
    state: SimpleEnumeration,
    expected: String
) {
    #expect(state.simpleDescription == expected)
}

@Test
func simpleEnumerationAdjustAdvancesPendingToShipped() {
    var order = SimpleEnumeration.pending

    order.adjust()

    #expect(order == .shipped(trackingNumber: "1Z999AA10123456784"))
}

@Test
func simpleEnumerationAdjustAdvancesShippedToDelivered() {
    var order = SimpleEnumeration.shipped(trackingNumber: "1Z999AA10123456784")

    order.adjust()

    #expect(order == .delivered)
}

@Test
func simpleEnumerationAdjustOnDeliveredStaysDelivered() {
    var order = SimpleEnumeration.delivered

    order.adjust()

    #expect(order == .delivered)
}

@Test
func simpleEnumerationAdvancesThroughFullLifecycle() {
    var order = SimpleEnumeration.pending

    order.adjust()
    #expect(order.simpleDescription == "Your order has been shipped. Tracking #: 1Z999AA10123456784")

    order.adjust()
    #expect(order.simpleDescription == "Your order has been delivered.")
}
