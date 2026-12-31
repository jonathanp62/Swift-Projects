// (#)Optionals.swift  0.1.0   12/22/2026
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

/// Optionals
struct Optionals: Demo {
    /// Run the demo
    func demo() {
        print(self.capitalize(nil))
        print(self.capitalize("hello"))

        let defaultValue = "Some default value"
        
        print(self.capitalizeWithDefault(nil, default: defaultValue))
        print(self.capitalizeWithDefault("hello", default: defaultValue))
        
        do {
            try print(self.capitalizeOrThrow(nil))
        } catch {
            print(error)
        }
        
        print(self.unwrapper("Hello"))
        
        if let result = self.mapToCapitalize(name: "jonathan") {
            print(result)   // JONATHAN
        }

        if let host = self.getHostFromURL("https://www.google.com") {
            print(host)     // www.google.com
        }

        print(self.stringsToInts(["1", "2", "3", nil, "4", "five"]))    // [1, 2, 3, 4]
        
        // Nil coalescing operator and optional chaining

        var name: String? = "John"
        var displayName = name ?? "No name"

        print(displayName)      // John
        print(name?.count ?? 0) // Optional chaining - 4

        name = nil
        displayName = name ?? "No name"

        print(displayName)      // No name
        print(name?.count ?? 0) // Optional chaining - 0
    }

    /// Capitalize a string, returning "No string provided" if the string is nil
    /// - Parameter string: The string to capitalize
    /// - Returns: The capitalized string or "No string provided" if the string is nil
    internal func capitalize(_ string: String?) -> String {
        guard let string else {
            return "No string provided"
        }
        
        return string.uppercased()
    }

    /// Capitalize a string, returning a default value if the string is nil
    /// - Parameters:
    ///   - string: The string to capitalize
    ///   - defaultValue: The default value to return if the string is nil
    /// - Returns: The capitalized string or the default value if the string is nil
    internal func capitalizeWithDefault(_ string: String?, default defaultValue: String) -> String {
        guard let string else {
            return defaultValue
        }
        
        return string.uppercased()
    }

    /// Capitalize a string, throwing an error if the string is nil
    /// - Parameter string: The string to capitalize
    /// - Returns: The capitalized string
    /// - Throws: An error if the string is nil
    internal func capitalizeOrThrow(_ string: String?) throws -> String {
        guard let string else {
            throw NSError(domain: "Optionals", code: 1, userInfo: [NSLocalizedDescriptionKey: "No string provided"])
        }
        
        return string.uppercased()
    }

    /// Unwrap a string, returning the string if it's not nil, or "No string provided" if it is nil
    /// - Parameter string: The string to unwrap
    /// - Returns: The unwrapped string or "No string provided" if the string is nil
    internal func unwrapper(_ string: String?) -> String {
        if let string {
            return string
        }
        
        return "No string specified"
    }

    /// Map a string to uppercase, returning nil if the string is nil
    /// - Parameter name: The string to map
    /// - Returns: The mapped string or nil if the string is nil
    internal func mapToCapitalize(name: String?) -> String? {
        return name.map { $0.uppercased() }
    }


    /// Get the host from a URL, returning nil if the URL is nil
    /// - Parameter url: The URL to get the host from
    /// - Returns: The host or nil if the URL is nil
    internal func getHostFromURL(_ url: String?) -> String? {
        return url
            .flatMap { URL(string: $0) }
            .flatMap { $0.host }
    }


    /// Convert an array of optional strings to an array of integers
    /// - Parameter strings: The array of optional strings to convert
    /// - Returns: An array of integers
    internal func stringsToInts(_ strings: [String?]) -> [Int] {
        // The flatMap unwraps the optional strings and converts them to integers or nils
        // The compactMap removes the nils and returns an array of integers
        
        return strings.compactMap { $0.flatMap { Int($0) } }
    }
}
