// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation

/// Main entry point for the Basics executable
@main
struct Basics {
    /// Entry point for the executable
    static func main() {
        let basics = Basics()

        basics.run()
    }

    /// Run the basics
    func run(write: (String) -> Void = { print($0) }) {
        // Make run write through a closure so the test can capture the output
        write(self.output(for: ["Running..."]))
    }

    private func output(for arguments: [String]) -> String {
        return arguments.first ?? "No arguments provided"
    }
}
