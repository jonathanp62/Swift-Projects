// (#)Bootstrap.swift  0.1.0   12/31/2026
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

import ArgumentParser

/// Main entry point for the application
@main
struct Bootstrap: AsyncParsableCommand {
    // A configuration, stores values that describe the command and its help text
    static let configuration = CommandConfiguration(
        commandName: "repos",
        abstract: "A Repos Git CLI tool"
    )

    // The directory or folder to operate on
    @Argument(help: "The directory or folder to operate on")
    var directory: String

    // When specified, only show repositories with uncommitted changes
    @Flag(help: "Show only repositories with uncommitted changes")
    var uncommitted: Bool = false

    // A validation check, runs automatically after parsing and before run()
    // Throw a ValidationError to reject bad input and exit with an error message
    // Usage: don't call this directly, ArgumentParser invokes it for you
    // e.g. `figgy hi -c 0` fails with "Please specify a count of at least 1."
    func validate() throws {
        guard !directory.isEmpty else {
            throw ValidationError("Please specify a directory or folder to operate on")
        }
    }

    // The main entry point, runs after validation
    // Usage: don't call this directly, ArgumentParser invokes it for you
    // e.g. `repos /path/to/directory` will call this method
    func run() async throws {
        let commandLineArgs = CommandLineArguments(
            directory: directory,
            uncommitted: uncommitted
        )
        
        try await Application().application(arguments: commandLineArgs)
    }
}
