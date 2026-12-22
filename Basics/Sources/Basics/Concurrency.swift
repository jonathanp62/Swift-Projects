// (#)Concurrency.swift  0.1.0   12/22/2026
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

/// Concurrency functions
struct Concurrency {
    /// An asynchronous function
    /// - Parameter server: The type of server
    /// - Returns: A numeric user ID
    static func fetchUserID(from server: String) async -> Int {
        if server == "primary" {
            return 97
        }
        
        return 501
    }
    
    /// An asynchronous function
    /// - Parameter server: The type of server
    /// - Returns: The name of the user
    static func fetchUsername(from server: String) async -> String {
        let userID = await fetchUserID(from: server)
        
        if userID == 501 {
            return "John Appleseed"
        }
        
        return "Guest"
    }
    
    /// An asynchronous function
    /// - Parameter server: The type of server
    static func connectUser(to server: String) async {
        async let userID = fetchUserID(from: server)
        async let username = fetchUsername(from: server)
        
        let greeting = await "Hello \(username), user ID \(userID)"
        
        print(greeting)
    }
}

// Actors are similar to classes, except they ensure that different asynchronous
// functions can safely interact with an instance of the same actor at the same time.

/// The server connection actor
actor ServerConnection {
    var server: String = "primary"
    private var activeUsers: [Int] = []
    
    func connect() async -> Int {
        let userID = await Concurrency.fetchUserID(from: server)
        
        activeUsers.append(userID)
        
        return userID
    }
}
