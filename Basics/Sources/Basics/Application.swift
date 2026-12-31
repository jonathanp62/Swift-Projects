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

/// The application that runs the basics
struct Application {
    /// Begin execution of the application
    /// - Parameter arguments: The arguments to pass to the application
    func application(arguments: [String]) {
        self.run()

        if (arguments.isEmpty) {
            self.demo(demoName: nil)
        } else {
            self.demo(demoName: arguments[0])
        }
    }

    /// Run the basics
    internal func run(write: (String) -> Void = { print($0) }) {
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
    private func demo(demoName: String?) {
        let demos: [any Demo] = self.registerDemos()

        guard let demoName else {
            self.all(demos: demos)
            return
        }

        // Variable demoName is unwrapped and in scope for the rest of the function

        // demo is typed as any Demo — the existential box, not the concrete type
        // type(of: demo) unwraps the box and returns the concrete type at runtime: Ranges.self, Arrays.self, etc.
        // String(describing:) converts the type to a string for comparison

        for demo in demos where demo.name == demoName {
            print(demo.title())
            demo.demo()
        }
    }

    /// Register all demos
    /// - Returns: An array of all demos
    private func registerDemos() -> [any Demo] {
        return [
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
            Where(),
            StructsVsClasses(),
            ARC(),
            AssociatedTypes(),
        ]
    }
    
    /// Run all demos plus concurrency and sneaky demo
    /// - Parameter demos: The demos to run
    private func all(demos: [any Demo]) {
        print(self.hello(person: nil))
        print(self.hello(person: "Jonathan"))

        for demo in demos {
            print(demo.title())
            demo.demo()
        }

        self.concurrency()
        self.sneaky()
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

    /// The sneaky function
    private func sneaky() {
        let concrete = SneakyDemo()
        let boxed: any Demo = concrete

        print(concrete.title()) // A Sneaky Demo
        print(boxed.title())    // ==========Running demo: SneakyDemo==========
    }
}

/// A sneaky demo used to demonstrate shadowing
struct SneakyDemo: Demo {
    /// The title of the demo
    /// - Returns: The title of the demo
    func title() -> String {
        return "A Sneaky Demo"
    }
    
    /// The demo function
    func demo() {
        print("Running demo: SneakyDemo")
    }
}
