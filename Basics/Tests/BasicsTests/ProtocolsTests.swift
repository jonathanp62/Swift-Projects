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
