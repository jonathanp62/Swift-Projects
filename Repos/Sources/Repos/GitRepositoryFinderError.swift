// (#)GitRepositoryFinderError.swift  0.1.0   01/01/2027
// 
// MIT License
// 
// Copyright (c) 2027 Jonathan M. Parker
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

/// Errors that can occur while running the finding Git repositories
enum GitRepositoryFinderError: Error, Equatable {
    /// The given path does not exist
    case directoryNotFound(String)
    /// The given path exists but is not a directory
    case notADirectory(String)
    /// The given directory exists but cannot be enumerated
    case cannotEnumerate(String)
}

/// Localized error description for GitRepositoryFinderError
extension GitRepositoryFinderError: LocalizedError {
    var errorDescription: String? {
        switch self {
            case .directoryNotFound(let path):
                return "Directory not found: \(path)"
            case .notADirectory(let path):
                return "Not a directory: \(path)"
            case .cannotEnumerate(let path):
                return "Cannot enumerate directory: \(path)"
        }
    }
}
