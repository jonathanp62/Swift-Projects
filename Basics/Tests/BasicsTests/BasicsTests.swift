// Write your test here and use APIs like `#expect(...)` to check expected conditions.
// Swift Testing Documentation
// https://developer.apple.com/documentation/testing

import Testing

@testable import Basics

@Test
func runPrintsRunning() {
    var captured: [String] = []

    Basics().run { captured.append($0) }

    #expect(captured == ["Running..."])
}
