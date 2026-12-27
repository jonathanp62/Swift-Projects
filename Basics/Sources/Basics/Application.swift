// (#)Application.swift  0.1.0   12/25/2026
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

/// Main entry point for the Basics executable
@main
struct Application {
    /// Entry point for the executable
    static func main() {
        let application = Application()

        application.run()
        application.demo()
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
            Optionals(),
            TypeCasting(),
            Properties(),
            SubscriptMethods(),
            Ranges(),
            Stride(),
            InOutParameters(),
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
