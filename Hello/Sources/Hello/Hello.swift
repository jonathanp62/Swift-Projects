// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation

/// Main application structure
@main
struct Hello {
    /// Default greeting message
    let greeting = "Hello, world!"
    
    /// Main entry point for the application
    static func main() throws {
        let app = Hello()

        try app.run()
    }

    /// Run the application logic
    func run() throws {
        let arguments = Array(CommandLine.arguments.dropFirst())   // Drop the first argument (the program name)

        print(output(for: arguments))
    }

    /// Greeting to print for the given arguments
    func output(for arguments: [String]) -> String {
        if let name = arguments.first {
            return "Hello, \(name)"
        }
        return greeting
    }
}
