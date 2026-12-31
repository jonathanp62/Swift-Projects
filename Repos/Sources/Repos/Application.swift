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
    func application(arguments: CommandLineArguments) throws {
        print("Begin handling directory \(arguments.directory) ...")

        try self.handleDirectory(directory: arguments.directory)

        print("... Done handling directory \(arguments.directory)")
    }

    /// Handle a directory by finding all Git repositories within it
    /// - Parameter directory: The directory to handle
    internal func handleDirectory(directory: String) throws {
        let repositories = try self.gitRepositories(directory: directory)
        
        print("Found \(repositories.count) Git repositories")
        
        for repository in repositories {
            print("  - \(repository.path)")
        }
    }

    /// Find all Git repositories within a directory
    /// - Parameter directory: The directory to search
    /// - Returns: A sorted array of URLs to Git repositories
    internal func gitRepositories(directory: String) throws -> [URL] {
        let rootURL = self.expandedPath(directory: directory)
        let fileManager = FileManager.default

        var repositories: [URL] = []

        print("Root URL: \(rootURL.path)")

        var isDirectory: ObjCBool = false

        guard fileManager.fileExists(atPath: rootURL.path, isDirectory: &isDirectory) else {
            throw ApplicationError.directoryNotFound(directory)
        }

        guard isDirectory.boolValue else {
            throw ApplicationError.notADirectory(directory)
        }

        // Check if the starting folder itself is a Git repository

        if self.isGitRepository(at: rootURL, fileManager: fileManager) {
            repositories.append(rootURL)
        }

        // Check subdirectories for Git repositories

        guard let enumerator = fileManager.enumerator(
            at: rootURL,
            includingPropertiesForKeys: [.isDirectoryKey],
            options: [.skipsHiddenFiles]
        ) else {
            throw ApplicationError.cannotEnumerate(directory)
        }

        for case let itemURL as URL in enumerator {
            let resourceValues = try itemURL.resourceValues(forKeys: [.isDirectoryKey])

            guard resourceValues.isDirectory == true else { continue }
            
            if self.isGitRepository(at: itemURL, fileManager: fileManager) {
                repositories.append(itemURL)    
                
                // Stop descending into this repo's subfolders (like .git or src/)

                enumerator.skipDescendants()
            }
        }

        // Sort alphabetically by folder name (Finder-style)
        
        return repositories.sorted {
            $0.lastPathComponent.localizedStandardCompare($1.lastPathComponent) == .orderedAscending
        }
    }

    /// Expand the given directory path
    /// - Parameter directory: The directory path to expand
    /// - Returns: The expanded directory path
    internal func expandedPath(directory: String) -> URL {
        return URL(filePath: directory, directoryHint: .isDirectory).standardizedFileURL
    }

    /// Check if the given URL is a Git repository
    /// - Parameters:
    ///   - url: The URL to check
    ///   - fileManager: The file manager to use
    /// - Returns: True if the URL is a Git repository, false otherwise
    internal func isGitRepository(at url: URL, fileManager: FileManager) -> Bool {
        let gitURL = url.appendingPathComponent(".git")

        return fileManager.fileExists(atPath: gitURL.path)
    }
}
