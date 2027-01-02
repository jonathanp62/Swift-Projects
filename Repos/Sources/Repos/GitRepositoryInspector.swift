// (#)GitRepositoryInspector.swift  0.1.0   01/01/2027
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

/// A struct that inspects a Git repository's status
struct GitRepositoryInspector {
    /// Inspect a Git repository without blocking the caller's thread
    ///
    /// The blocking git process runs on a global dispatch queue so it doesn't tie up
    /// a thread in Swift's cooperative pool while it waits.
    /// - Parameter url: The URL of the repository to inspect
    /// - Returns: The branch name, number of changed/untracked files, and the
    ///   ahead/behind counts relative to the upstream branch (nil if no upstream)
    /// - Throws: A ``GitRepositoryInspectorError`` if git cannot inspect the repository
    func inspect(repository url: URL) async throws -> (branch: String, changes: Int, ahead: Int?, behind: Int?) {
        try await withCheckedThrowingContinuation { continuation in
            DispatchQueue.global().async {
                continuation.resume(with: Result { try self.inspectSynchronously(repository: url) })
            }
        }
    }

    /// Inspect a Git repository's branch, changes, and ahead/behind counts,
    /// blocking the current thread until git exits
    /// - Parameter url: The URL of the repository to inspect
    /// - Returns: The branch name, number of changed/untracked files, and the
    ///   ahead/behind counts relative to the upstream branch (nil if no upstream)
    /// - Throws: A ``GitRepositoryInspectorError`` if git cannot inspect the repository
    private func inspectSynchronously(repository url: URL) throws -> (branch: String, changes: Int, ahead: Int?, behind: Int?) {
        let process = Process()
        let pipe = Pipe()

        process.executableURL = URL(filePath: "/usr/bin/git")
        process.arguments = ["-C", url.path, "status", "--porcelain=v2", "--branch"]
        process.standardOutput = pipe
        process.standardError = FileHandle.nullDevice

        try process.run()

        // Read to EOF before waiting so a large output can't deadlock the pipe
        let data = pipe.fileHandleForReading.readDataToEndOfFile()
        process.waitUntilExit()

        guard process.terminationStatus == 0 else {
            throw GitRepositoryInspectorError.statusFailed(url.path, process.terminationStatus)
        }

        // Parse the --porcelain=v2 --branch output, e.g.
        //   # branch.head main
        //   # branch.ab +2 -1
        //   1 .M N... 100644 100644 100644 <hash> <hash> file

        var branch = "?"
        var ahead: Int? = nil
        var behind: Int? = nil
        var changes = 0

        for line in String(decoding: data, as: UTF8.self).split(separator: "\n") {
            if line.hasPrefix("# branch.head ") {
                branch = String(line.dropFirst("# branch.head ".count))
            } else if line.hasPrefix("# branch.ab ") {
                for token in line.dropFirst("# branch.ab ".count).split(separator: " ") {
                    if token.hasPrefix("+") {
                        ahead = Int(token.dropFirst())
                    } else if token.hasPrefix("-") {
                        behind = Int(token.dropFirst())
                    }
                }
            } else if !line.hasPrefix("#") {
                changes += 1
            }
        }

        return (branch, changes, ahead, behind)
    }
}
