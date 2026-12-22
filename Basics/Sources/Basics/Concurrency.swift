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
