// (#)Variables.swift  0.1.0   12/22/2026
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

/// Variables and Constants
struct Variables: Demo {
    /// Run the demo
    func demo() {
        // Variables - Here myVariable is declared but not initialized
        
        var myVariable: Int
        
        myVariable = 94

        // Constants
        
        let implicitDouble = 70.0
        let explicitDouble: Double = 70

        print("Implicit Double: \(implicitDouble)")
        print("Explicit Double: \(explicitDouble)")

        let label = "The width is "
        let width = myVariable
        let widthLabel = label + String(width)

        self.printWidth(value: widthLabel)
        self.applesAndOranges()
    }

    /// Print the value as a width
    /// - Parameter value: The width as a string
    private func printWidth(value: String) {
        print(value)
    }

    /// The apples and oranges function
    private func applesAndOranges() {
        let apples = 3
        let oranges = 5
        let appleSummary = "I have \(apples) apples."
        let fruitSummary = "I have \(apples + oranges) pieces of fruit."

        print(appleSummary)
        print(fruitSummary)
    }
}
