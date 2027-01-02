// (#)GitRepositoryInspectorTests.swift  0.1.0   01/01/2027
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

struct GitRepositoryInspectorTests {
    @Test func throwsForNonRepository() async throws {
        try await withTemporaryDirectory { root in
            await #expect(throws: GitRepositoryInspectorError.self) {
                try await GitRepositoryInspector().inspect(repository: root)
            }
        }
    }

    @Test func inspectsCleanRepository() async throws {
        try await withTemporaryDirectory { root in
            try git(["init", "-b", "main"], in: root)

            let status = try await GitRepositoryInspector().inspect(repository: root)
            #expect(status.branch == "main")
            #expect(status.changes == 0)
        }
    }

    @Test func countsChangedAndUntrackedFiles() async throws {
        try await withTemporaryDirectory { root in
            try git(["init", "-b", "main"], in: root)
            try Data().write(to: root.appendingPathComponent("a.txt"))
            try Data().write(to: root.appendingPathComponent("b.txt"))

            let status = try await GitRepositoryInspector().inspect(repository: root)
            #expect(status.changes == 2)
        }
    }

    @Test func noUpstreamReportsNilAheadAndBehind() async throws {
        try await withTemporaryDirectory { root in
            try git(["init", "-b", "main"], in: root)

            let status = try await GitRepositoryInspector().inspect(repository: root)
            #expect(status.ahead == nil)
            #expect(status.behind == nil)
        }
    }

    @Test func reportsAheadAndBehindCounts() async throws {
        try await withTemporaryDirectory { root in
            let remote = root.appendingPathComponent("remote.git")
            let repository = root.appendingPathComponent("repo")
            let other = root.appendingPathComponent("other")

            try git(["init", "--bare", remote.path], in: root)
            try git(["init", "-b", "main", repository.path], in: root)
            try gitCommitFile(named: "a.txt", message: "init", in: repository)
            try git(["remote", "add", "origin", remote.path], in: repository)
            try git(["push", "-u", "origin", "main"], in: repository)

            // A second clone commits and pushes, leaving repo one behind
            try git(["clone", remote.path, other.path], in: root)
            try gitCommitFile(named: "b.txt", message: "remote commit", in: other)
            try git(["push", "origin", "main"], in: other)
            try git(["fetch", "origin"], in: repository)

            // A local commit leaves repo one ahead as well
            try gitCommitFile(named: "c.txt", message: "local commit", in: repository)

            let status = try await GitRepositoryInspector().inspect(repository: repository)
            #expect(status.ahead == 1)
            #expect(status.behind == 1)
        }
    }

    @Test func inspectsRepositoriesConcurrently() async throws {
        try await withTemporaryDirectory { root in
            let clean = root.appendingPathComponent("clean")
            let dirty = root.appendingPathComponent("dirty")

            try git(["init", "-b", "main", clean.path], in: root)
            try git(["init", "-b", "main", dirty.path], in: root)
            try Data().write(to: dirty.appendingPathComponent("a.txt"))

            async let cleanStatus = GitRepositoryInspector().inspect(repository: clean)
            async let dirtyStatus = GitRepositoryInspector().inspect(repository: dirty)

            #expect(try await cleanStatus.changes == 0)
            #expect(try await dirtyStatus.changes == 1)
        }
    }
}
