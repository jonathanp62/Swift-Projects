// ConcurrencyTests.swift  0.1.0   12/22/2026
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

import Testing

@testable import Basics

@Test(arguments: [
    ("primary", 97),
    ("secondary", 501),
])
func fetchUserIDReturnsID(server: String, expected: Int) async {
    #expect(await Concurrency.fetchUserID(from: server) == expected)
}

@Test(arguments: [
    ("primary", "Guest"),
    ("secondary", "John Appleseed"),
])
func fetchUsernameReturnsName(server: String, expected: String) async {
    #expect(await Concurrency.fetchUsername(from: server) == expected)
}

@Test
func connectUserCompletes() async {
    await Concurrency.connectUser(to: "primary")
}

@Test
func serverConnectionReturnsPrimaryUserID() async {
    let userID = await ServerConnection().connect()

    #expect(userID == 97)
}

@Test
func serverConnectionDefaultsToPrimaryServer() async {
    #expect(await ServerConnection().server == "primary")
}

@Test
func serverConnectionHandlesConcurrentConnects() async {
    let connection = ServerConnection()

    let userIDs = await withTaskGroup(of: Int.self) { group in
        for _ in 0..<10 {
            group.addTask { await connection.connect() }
        }

        var results: [Int] = []

        for await userID in group {
            results.append(userID)
        }

        return results
    }

    #expect(userIDs.count == 10)
    #expect(userIDs.allSatisfy { $0 == 97 })
}
