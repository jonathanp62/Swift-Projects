// (#)GitRepositoryFinderTests.swift  0.1.0   01/01/2027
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
import Testing
@testable import Repos

struct GitRepositoryFinderTests {
    @Test func throwsDirectoryNotFoundForMissingPath() {
        #expect(throws: GitRepositoryFinderError.directoryNotFound("/no/such/path")) {
            try GitRepositoryFinder().find(directory: "/no/such/path")
        }
    }

    @Test func throwsNotADirectoryForFilePath() throws {
        try withTemporaryDirectory { root in
            let file = root.appendingPathComponent("file.txt")
            try Data().write(to: file)

            #expect(throws: GitRepositoryFinderError.notADirectory(file.path)) {
                try GitRepositoryFinder().find(directory: file.path)
            }
        }
    }

    @Test func returnsEmptyWhenNoRepositoriesExist() throws {
        try withTemporaryDirectory { root in
            try FileManager.default.createDirectory(
                at: root.appendingPathComponent("plain", isDirectory: true),
                withIntermediateDirectories: true
            )

            let repositories = try GitRepositoryFinder().find(directory: root.path)
            #expect(repositories.isEmpty)
        }
    }

    @Test func findsRepositoriesSortedByName() throws {
        try withTemporaryDirectory { root in
            try makeGitRepository(named: "gamma", in: root)
            try makeGitRepository(named: "Alpha", in: root)
            try makeGitRepository(named: "beta", in: root)

            let repositories = try GitRepositoryFinder().find(directory: root.path)
            #expect(repositories.map(\.lastPathComponent) == ["Alpha", "beta", "gamma"])
        }
    }

    @Test func includesRootDirectoryWhenItIsARepository() throws {
        try withTemporaryDirectory { root in
            try makeGitRepository(named: "child", in: root)
            try FileManager.default.createDirectory(
                at: root.appendingPathComponent(".git", isDirectory: true),
                withIntermediateDirectories: true
            )

            let repositories = try GitRepositoryFinder().find(directory: root.path)
            #expect(repositories.count == 2)
            #expect(repositories.contains { $0.lastPathComponent == root.lastPathComponent })
        }
    }

    @Test func doesNotDescendIntoFoundRepositories() throws {
        try withTemporaryDirectory { root in
            let outer = try makeGitRepository(named: "outer", in: root)
            try makeGitRepository(named: "inner", in: outer)

            let repositories = try GitRepositoryFinder().find(directory: root.path)
            #expect(repositories.map(\.lastPathComponent) == ["outer"])
        }
    }

    @Test func treatsGitFileAsRepository() throws {
        // Git worktrees and submodules use a .git file rather than a .git directory
        try withTemporaryDirectory { root in
            let worktree = root.appendingPathComponent("worktree", isDirectory: true)
            try FileManager.default.createDirectory(at: worktree, withIntermediateDirectories: true)
            try Data("gitdir: /elsewhere".utf8).write(to: worktree.appendingPathComponent(".git"))

            let repositories = try GitRepositoryFinder().find(directory: root.path)
            #expect(repositories.map(\.lastPathComponent) == ["worktree"])
        }
    }
}

struct GitRepositoryFinderErrorTests {
    @Test func errorDescriptions() {
        #expect(GitRepositoryFinderError.directoryNotFound("/a").errorDescription == "Directory not found: /a")
        #expect(GitRepositoryFinderError.notADirectory("/b").errorDescription == "Not a directory: /b")
        #expect(GitRepositoryFinderError.cannotEnumerate("/c").errorDescription == "Cannot enumerate directory: /c")
    }
}
