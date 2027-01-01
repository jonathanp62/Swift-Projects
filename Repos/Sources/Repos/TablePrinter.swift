// (#)TablePrinter.swift  0.1.0   01/01/2027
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

/// A simple table printer for displaying repository status information.
struct TablePrinter {
    /// Prints the repository status information in a formatted table.
    ///
    /// - Parameter repos: An array of `RepoStatus` objects to display.
    func print(repos: [RepoStatus]) {
        let headers = ["REPO", "BRANCH", "CHANGES", "AHEAD", "BEHIND"]

        let rows = repos.map {
            [$0.name, $0.branch,
             $0.changes == 0 ? "clean" : "\($0.changes)",
             $0.ahead.map(String.init) ?? "-",
             $0.behind.map(String.init) ?? "-"]
        }

        let widths = headers.indices.map { i in
           ([headers[i]] + rows.map { $0[i] }).map(\.count).max() ?? 0
        }

        func line(_ cells: [String]) -> String {
            zip(cells, widths)
               .map { $0.padding(toLength: $1, withPad: " ", startingAt: 0) }
               .joined(separator: "  ")
        }

        // Using the Swift.print function to print to stdout because this
        // this method's name is also "print"
        // and we want to avoid any potential naming conflicts

        Swift.print(line(headers))

        rows.forEach { Swift.print(line($0)) }
    }
}
