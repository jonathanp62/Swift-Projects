// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation

@main
struct Hello {
    let greeting = "Hello, world!"
    
    static func main() throws {
        let app = Hello()

        try app.run()
    }

    func run() throws {
        print(self.greeting)
    }
}
