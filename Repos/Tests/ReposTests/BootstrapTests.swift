// (#)BootstrapTests.swift  0.1.0   12/31/2026
//
// MIT License
//
// Copyright (c) 2026 Jonathan M. Parker
//
// Permission is hereby granted, free of charge, to any person obtaining a copy
// of this software and associated documentation files (the "Software"), to deal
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
//

import ArgumentParser
import Testing
@testable import Repos

struct BootstrapTests {
    @Test func hasExpectedConfiguration() {
        #expect(Bootstrap.configuration.commandName == "repos")
        #expect(Bootstrap.configuration.abstract == "A Repos Git CLI tool")
    }

    @Test func parsesDirectoryArgument() throws {
        let command = try Bootstrap.parse(["/usr/local"])
        #expect(command.directory == "/usr/local")
    }

    @Test func missingDirectoryFailsToParse() {
        #expect(throws: (any Error).self) {
            try Bootstrap.parse([])
        }
    }

    @Test func emptyDirectoryFailsValidation() {
        #expect {
            try Bootstrap.parse([""])
        } throws: { error in
            String(describing: error).contains("Please specify a directory or folder to operate on")
        }
    }

    @Test func nonEmptyDirectoryPassesValidation() throws {
        let command = try Bootstrap.parse(["/tmp"])
        try command.validate()
    }
}
