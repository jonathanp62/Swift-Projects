// StructsVsClassesTests.swift  0.1.0   12/29/2026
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

@Test
func classIdentityDistinguishesSameInstance() {
    let configA = ServerConfig(host: "localhost", name: "ServerA")
    let configB = configA
    let configC = ServerConfig(host: "localhost", name: "ServerC")

    #expect(configA === configB)
    #expect(configB !== configC)
    #expect(configA !== configC)
}

@Test
func classEqualityComparesValues() {
    let configA = ServerConfig(host: "localhost", name: "ServerA")
    let configB = configA
    let configC = ServerConfig(host: "localhost", name: "ServerC")

    #expect(configA == configB)
    #expect(configA != configC)
}

@Test
func classEqualityMatchesEqualValuesAcrossInstances() {
    let configA = ServerConfig(host: "localhost", name: "ServerA")
    let configC = ServerConfig(host: "localhost", name: "ServerA")

    #expect(configA !== configC)
    #expect(configA == configC)
}

@Test
func structEqualityIgnoresIdentity() {
    let configA = ComputerConfig(name: "MacBook")
    let configB = ComputerConfig(name: "Mac Mini")
    let configD = configA

    #expect(configA == configD)
    #expect(configA != configB)
}

@Test
func setDeduplicatesEqualClassInstances() {
    let configA = ServerConfig(host: "localhost", name: "ServerA")
    let configB = ServerConfig(host: "localhost", name: "ServerB")
    let configC = ServerConfig(host: "localhost", name: "ServerA")

    var servers = Set<ServerConfig>()

    servers.insert(configA)
    servers.insert(configB)
    servers.insert(configC)

    #expect(servers.count == 2)
}

@Test
func copyOnWriteSharesValueUntilMutation() {
    let boxA = CopyOnWriteBox("Initial Payload")
    var boxB = boxA

    #expect(boxB.value == "Initial Payload")

    boxB.value = "Updated Payload"

    #expect(boxA.value == "Initial Payload")
    #expect(boxB.value == "Updated Payload")
}

@Test
func copyOnWriteMutatesInPlaceAfterCopy() {
    var box = CopyOnWriteBox("Initial Payload")

    box.value = "Updated Again"

    #expect(box.value == "Updated Again")
}
