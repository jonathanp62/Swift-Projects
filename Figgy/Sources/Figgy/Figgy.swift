// The Swift Programming Language
// https://docs.swift.org/swift-book
//
// Swift Argument Parser
// https://swiftpackageindex.com/apple/swift-argument-parser/documentation

import ArgumentParser
import Figlet

/// The main command entry point for the Figgy CLI tool.
///
/// This struct conforms to `ParsableCommand` and serves as the root command
/// for the Figgy application. It provides a simple interface for printing
/// messages with configurable options.
///
/// ArgumentParser calls validate() after parsing for any extra checks, then calls run().
/// commandName sets the name shown in help, which is also the name we’ll install the tool under later.
@main
struct Figgy: ParsableCommand {
    // A configuration, stores values that describe the command and its help text
    static let configuration = CommandConfiguration(
        commandName: "figgy",
        abstract: "A Figgy CLI tool"
    )

    // A positional value
    @Argument(help: "The message to print")
    var message: String

    // A named value, .shortAndLong accepts both -c and --count
    @Option(name: .shortAndLong, help: "The number of times to print the message")
    var count = 1

    // A flag, accepts only --uppercase
    @Flag(help: "Convert the message to uppercase")
    var uppercase = false

    // A validation check, runs automatically after parsing and before run()
    // Throw a ValidationError to reject bad input and exit with an error message
    // Usage: don't call this directly, ArgumentParser invokes it for you
    // e.g. `figgy hi -c 0` fails with "Please specify a count of at least 1."
    func validate() throws {
        guard count >= 1 else {
            throw ValidationError("Please specify a count of at least 1")
        }
    }

    // The main entry point, runs after validation
    // Usage: don't call this directly, ArgumentParser invokes it for you
    // e.g. `figgy hi -c 3 -u` prints "HI" three times
    func run() throws {
        let text = uppercase ? message.uppercased() : message

        for _ in 0..<count {
            Figlet.say(text)
        }
    }
}
