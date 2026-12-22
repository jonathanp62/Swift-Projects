// (#)Dictionaries.swift  0.1.0   12/22/2026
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

/// Dictionaries
struct Dictionaries: Demo {
    /// Run the demo
    func demo() {
        var occupations = [
            "Malcolm": "Captain",
            "Kaylee": "Mechanic",
         ]

        // Add a new entry

        occupations = self.addOccupation(occupations: occupations, name: "Jayne", occupation: "Public Relations")

        print(occupations)
    }

    /// Add an occupation to the dictionary
    /// - Parameters:
    ///   - occupations: The dictionary of occupations
    ///   - name: The name of the person
    ///   - occupation: The occupation of the person
    /// - Returns: The updated dictionary of occupations
    internal func addOccupation(occupations: [String: String], name: String, occupation: String) -> [String: String] {
        var updatedOccupations = occupations
        
        updatedOccupations[name] = occupation

        return updatedOccupations
    }
}
