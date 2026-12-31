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

/// Serializes stdout capture so parallel tests don't race on fd 1
private let stdoutCaptureLock = NSLock()

/// Redirects stdout to a pipe while `body` runs and returns what was printed
private func captureStdout(_ body: () -> Void) -> String {
    stdoutCaptureLock.lock()
    defer { stdoutCaptureLock.unlock() }

    let pipe = Pipe()
    let original = dup(FileHandle.standardOutput.fileDescriptor)
    dup2(pipe.fileHandleForWriting.fileDescriptor, FileHandle.standardOutput.fileDescriptor)
    body()
    fflush(stdout)
    dup2(original, FileHandle.standardOutput.fileDescriptor)
    close(original)
    try? pipe.fileHandleForWriting.close()
    let data = pipe.fileHandleForReading.readDataToEndOfFile()
    return String(decoding: data, as: UTF8.self)
}

struct ApplicationTests {
    @Test func printsBeginAndDoneForDirectory() {
        let output = captureStdout {
            try? Application().application(arguments: CommandLineArguments(directory: "/tmp"))
        }
        #expect(output.contains("Begin handling directory /tmp ..."))
        #expect(output.contains("... Done handling directory /tmp"))
    }

    @Test func throwsForMissingDirectory() {
        #expect(throws: ApplicationError.directoryNotFound("/no/such/path")) {
            try Application().application(arguments: CommandLineArguments(directory: "/no/such/path"))
        }
    }

    @Test func runPrintsBeginAndDoneForDirectory() throws {
        let command = try Bootstrap.parse(["/var"])
        let output = captureStdout {
            try? command.run()
        }
        #expect(output.contains("Begin handling directory /var ..."))
        #expect(output.contains("... Done handling directory /var"))
    }
}
