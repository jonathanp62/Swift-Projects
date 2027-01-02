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

@Suite(.serialized)
struct ApplicationTests {
    @Test func printsHandlingForDirectory() async {
        let output = await captureStdout {
            try? await Application().application(arguments: CommandLineArguments(directory: "/tmp", uncommitted: false))
        }
        #expect(output.contains("Handling /tmp"))
    }

    @Test func printsRepositoryStatusTable() async throws {
        try await withTemporaryDirectory { root in
            try FileManager.default.createDirectory(
                at: root.appendingPathComponent(".git", isDirectory: true),
                withIntermediateDirectories: true
            )
            try makeGitRepository(named: "alpha", in: root)

            let output = await captureStdout {
                try? await Application().application(arguments: CommandLineArguments(directory: root.path, uncommitted: false))
            }

            #expect(output.contains("Found 2 Git repositories"))
            #expect(output.contains("REPO"))
            #expect(output.contains("BRANCH"))
            #expect(output.contains("alpha"))
        }
    }

    @Test func propagatesFinderErrors() async {
        _ = await captureStdout {
            await #expect(throws: (any Error).self) {
                try await Application().application(arguments: CommandLineArguments(directory: "/no/such/path", uncommitted: false))
            }
        }
    }

    @Test func runPrintsStatusTable() async throws {
        try await withTemporaryDirectory { root in
            try makeGitRepository(named: "alpha", in: root)

            let command = try Bootstrap.parse([root.path])
            let output = await captureStdout {
                try? await command.run()
            }

            #expect(output.contains("Handling"))
            #expect(output.contains("REPO"))
            #expect(output.contains("alpha"))
        }
    }

    // MARK: - visible(statuses:uncommitted:)

    private let clean = RepoStatus(name: "tidy", branch: "main", changes: 0, ahead: 0, behind: 0)
    private let dirty = RepoStatus(name: "messy", branch: "main", changes: 3, ahead: nil, behind: nil)

    @Test func visibleReturnsAllWhenUncommittedIsFalse() {
        let shown = Application().visible(statuses: [clean, dirty], uncommitted: false)
        #expect(shown.map(\.name) == ["tidy", "messy"])
    }

    @Test func visibleReturnsOnlyChangedWhenUncommittedIsTrue() {
        let shown = Application().visible(statuses: [clean, dirty], uncommitted: true)
        #expect(shown.map(\.name) == ["messy"])
    }

    @Test func visibleReturnsEmptyWhenAllCleanAndUncommittedIsTrue() {
        #expect(Application().visible(statuses: [clean, clean], uncommitted: true).isEmpty)
    }

    @Test(arguments: [false, true])
    func visibleReturnsEmptyForNoStatuses(uncommitted: Bool) {
        #expect(Application().visible(statuses: [], uncommitted: uncommitted).isEmpty)
    }

    @Test func visiblePreservesOrderOfChangedRepositories() {
        let first = RepoStatus(name: "first", branch: "main", changes: 1, ahead: nil, behind: nil)
        let second = RepoStatus(name: "second", branch: "main", changes: 2, ahead: nil, behind: nil)
        let shown = Application().visible(statuses: [second, clean, first], uncommitted: true)
        #expect(shown.map(\.name) == ["second", "first"])
    }

    // MARK: - --uncommitted end to end

    /// Creates a committed, clean repository "tidy" and one with an untracked file "messy"
    private func makeTidyAndMessyRepositories(in root: URL) throws {
        let tidy = root.appendingPathComponent("tidy", isDirectory: true)
        let messy = root.appendingPathComponent("messy", isDirectory: true)

        for repository in [tidy, messy] {
            try FileManager.default.createDirectory(at: repository, withIntermediateDirectories: true)
            try git(["init", "--quiet"], in: repository)
            try gitCommitFile(named: "README", message: "Initial commit", in: repository)
        }

        try Data().write(to: messy.appendingPathComponent("untracked.txt"))
    }

    @Test func uncommittedHidesCleanRepositories() async throws {
        try await withTemporaryDirectory { root in
            try makeTidyAndMessyRepositories(in: root)

            let output = await captureStdout {
                try? await Application().application(arguments: CommandLineArguments(directory: root.path, uncommitted: true))
            }

            #expect(output.contains("messy"))
            #expect(!output.contains("tidy"))
        }
    }

    @Test func withoutUncommittedShowsAllRepositories() async throws {
        try await withTemporaryDirectory { root in
            try makeTidyAndMessyRepositories(in: root)

            let output = await captureStdout {
                try? await Application().application(arguments: CommandLineArguments(directory: root.path, uncommitted: false))
            }

            #expect(output.contains("messy"))
            #expect(output.contains("tidy"))
        }
    }

    @Test func runWithUncommittedFlagHidesCleanRepositories() async throws {
        try await withTemporaryDirectory { root in
            try makeTidyAndMessyRepositories(in: root)

            let command = try Bootstrap.parse([root.path, "--uncommitted"])
            let output = await captureStdout {
                try? await command.run()
            }

            #expect(output.contains("messy"))
            #expect(!output.contains("tidy"))
        }
    }
}
