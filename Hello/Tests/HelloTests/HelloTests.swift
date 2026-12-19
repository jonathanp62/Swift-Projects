// Write your test here and use APIs like `#expect(...)` to check expected conditions.
// Swift Testing Documentation
// https://developer.apple.com/documentation/testing

import Testing

@testable import Hello

/// Test cases for the Hello application
@Test
func defaultGreeting() async throws {     
    let app = Hello()
    #expect(app.output(for: []) == "Hello, world!")
}

@Test
func argumentGreeting() async throws {    
    let app = Hello()
    #expect(app.output(for: ["Jonathan"]) == "Hello, Jonathan")
}
