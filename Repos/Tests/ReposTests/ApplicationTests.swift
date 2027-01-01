// (#)ApplicationTests.swift  0.1.0   12/31/2026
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

import Foundation
import Testing

@testable import Repos

struct ApplicationTests {
    @Test func printsHandlingForDirectory() {
        let output = captureStdout {
            try? Application().application(arguments: CommandLineArguments(directory: "/tmp"))
        }
        #expect(output.contains("Handling /tmp"))
    }

    @Test func printsRepositoryStatusTable() throws {
        try withTemporaryDirectory { root in
            try FileManager.default.createDirectory(
                at: root.appendingPathComponent(".git", isDirectory: true),
                withIntermediateDirectories: true
            )
            try makeGitRepository(named: "alpha", in: root)

            let output = captureStdout {
                try? Application().application(arguments: CommandLineArguments(directory: root.path))
            }

            #expect(output.contains("Found 2 Git repositories"))
            #expect(output.contains("REPO"))
            #expect(output.contains("BRANCH"))
            #expect(output.contains("alpha"))
        }
    }

    @Test func propagatesFinderErrors() {
        _ = captureStdout {
            #expect(throws: (any Error).self) {
                try Application().application(arguments: CommandLineArguments(directory: "/no/such/path"))
            }
        }
    }

    @Test func runPrintsStatusTable() throws {
        try withTemporaryDirectory { root in
            try makeGitRepository(named: "alpha", in: root)

            let command = try Bootstrap.parse([root.path])
            let output = captureStdout {
                try? command.run()
            }

            #expect(output.contains("Handling"))
            #expect(output.contains("REPO"))
            #expect(output.contains("alpha"))
        }
    }
}
