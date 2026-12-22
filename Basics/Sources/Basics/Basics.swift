// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation

/// Main entry point for the Basics executable
@main
struct Basics {
    /// Entry point for the executable
    static func main() {
        let basics = Basics()

        basics.run()
        basics.demo()
    }

    /// Run the basics
    func run(write: (String) -> Void = { print($0) }) {
        // Make run write through a closure so the test can capture the output
        write(self.output(for: ["Running..."]))
    }

    /// Get the output for the given arguments
    /// - Parameter arguments: The arguments to get the output for
    /// - Returns: The output string
    private func output(for arguments: [String]) -> String {
        return arguments.first ?? "No arguments provided"
    }

    /// Run the demo
    private func demo() {
        print(self.hello(person: nil))
        print(self.hello(person: "Jonathan"))

        let demos: [any Demo] = [
            Variables(),
            Arrays(),
            Dictionaries(),
            ControlFlow(),
            Functions(),
            Closures(),
            ErrorHandling(),
            Generics(),
            Protocols(),
            Enumerations(),
            Classes(),
        ]

        for demo in demos {
            demo.demo()
        }

        self.concurrency()
    }

    /// The hello function
    /// - Parameter person: The optional name of the person
    /// - Returns: A personalized greeting string
    private func hello(person: String?) -> String {
        guard let person else {
            return "Hello!"
        }
        
        return "Hello, \(person)!"
    }

    /// The concurrency function
    private func concurrency() {
        let dispatchGroup = DispatchGroup()
        let servers = ["primary", "secondary"]

        dispatchGroup.enter()
        
        Task.detached {
            await withTaskGroup(of: Void.self) { taskGroup in
                for server in servers {
                    taskGroup.addTask {
                        await Concurrency.connectUser(to: server)
                    }
                }
            }
            
            let serverConnection = ServerConnection()
            let userID = await serverConnection.connect()
            
            print("User ID: \(userID)")
            
            dispatchGroup.leave()
        }
        
        dispatchGroup.wait()
    }
}
