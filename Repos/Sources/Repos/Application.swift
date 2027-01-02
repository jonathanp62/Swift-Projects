// (#)Application.swift  0.1.0   12/31/2026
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

import Foundation

/// The application that runs the basics
struct Application {
    /// Run the application with the given arguments
    /// - Parameter arguments: The arguments to run the application with
    /// - Throws: An ``ApplicationError`` if the directory cannot be handled
    func application(arguments: CommandLineArguments) async throws {
        print("Handling \(arguments.directory)")

        try await self.handleDirectory(
            directory: arguments.directory,
            uncommitted: arguments.uncommitted
        )
    }

    /// Handle a directory by finding all Git repositories within it
    /// - Parameter directory: The directory to handle
    /// - Parameter uncommitted: Whether to show only repositories with uncommitted changes
    internal func handleDirectory(directory: String, uncommitted: Bool) async throws {
        let gitRepositoryFinder = GitRepositoryFinder()
        let repositories = try gitRepositoryFinder.find(directory: directory)
        let rootComponents = gitRepositoryFinder.expandedPath(directory: directory).pathComponents

        print("Found \(repositories.count) Git repositories")

        var statuses: [RepoStatus] = []

        for repository in repositories {
            let components = repository.pathComponents
            var name = repository.path

            if components.starts(with: rootComponents) {
                let relative = components.dropFirst(rootComponents.count)
                name = relative.isEmpty ? "." : relative.joined(separator: "/")
            }

            let info = try? await GitRepositoryInspector().inspect(repository: repository)

            statuses.append(RepoStatus(
                name: name,
                branch: info?.branch ?? "?",
                changes: info?.changes ?? 0,
                ahead: info?.ahead,
                behind: info?.behind
            ))
        }

        let shownStatuses: [RepoStatus] = self.visible(
            statuses: statuses,
            uncommitted: uncommitted
        )
        
        TablePrinter().print(repos: shownStatuses)
    }

    /// Filter repositories based on whether they have uncommitted changes
    /// - Parameter statuses: The repository statuses to filter
    /// - Parameter uncommitted: Whether to show only repositories with uncommitted changes
    /// - Returns: The filtered repository statuses
    internal func visible(statuses: [RepoStatus], uncommitted: Bool) -> [RepoStatus] {
        uncommitted ? statuses.filter { $0.changes > 0 } : statuses
    }
}
