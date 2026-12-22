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
