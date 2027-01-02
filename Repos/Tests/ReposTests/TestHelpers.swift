// (#)TestHelpers.swift  0.1.0   01/01/2027
//
// MIT License
//
// Copyright (c) 2027 Jonathan M. Parker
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

/// Serializes stdout capture so parallel tests don't race on fd 1
private let stdoutCaptureLock = NSLock()

/// Redirects stdout to a pipe while `body` runs and returns what was printed
func captureStdout(_ body: () -> Void) -> String {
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

/// Creates an empty temporary directory, passes its URL to `body`, and removes it afterward
func withTemporaryDirectory(_ body: (URL) throws -> Void) throws {
    let root = FileManager.default.temporaryDirectory
        .appendingPathComponent("ReposTests-\(UUID().uuidString)", isDirectory: true)

    try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
    defer { try? FileManager.default.removeItem(at: root) }

    try body(root)
}

/// Async variant of ``withTemporaryDirectory(_:)`` for tests that await inside `body`
func withTemporaryDirectory(_ body: (URL) async throws -> Void) async throws {
    let root = FileManager.default.temporaryDirectory
        .appendingPathComponent("ReposTests-\(UUID().uuidString)", isDirectory: true)

    try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
    defer { try? FileManager.default.removeItem(at: root) }

    try await body(root)
}

/// Creates a Git repository (a directory containing a .git directory) under root
@discardableResult
func makeGitRepository(named name: String, in root: URL) throws -> URL {
    let repository = root.appendingPathComponent(name, isDirectory: true)

    try FileManager.default.createDirectory(
        at: repository.appendingPathComponent(".git"),
        withIntermediateDirectories: true
    )

    return repository
}

/// Runs git with the given arguments inside `url` and fails on a non-zero exit
func git(_ arguments: [String], in url: URL) throws {
    let process = Process()

    process.executableURL = URL(filePath: "/usr/bin/git")
    process.arguments = ["-C", url.path] + arguments
    process.standardOutput = FileHandle.nullDevice
    process.standardError = FileHandle.nullDevice

    try process.run()
    process.waitUntilExit()

    guard process.terminationStatus == 0 else {
        throw NSError(
            domain: "ReposTests.git",
            code: Int(process.terminationStatus),
            userInfo: [NSLocalizedDescriptionKey: "git \(arguments.joined(separator: " ")) failed"]
        )
    }
}

/// Commits a file inside a repository using a fixed test identity
func gitCommitFile(named name: String, message: String, in url: URL) throws {
    try Data().write(to: url.appendingPathComponent(name))
    try git(["add", name], in: url)
    try git(
        ["-c", "user.name=Tests", "-c", "user.email=tests@example.com", "commit", "-m", message],
        in: url
    )
}
