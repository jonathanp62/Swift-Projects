// (#)Demo.swift  0.1.0   12/22/2026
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

// ============================================================================
// PROTOCOL EXTENSIONS & DISPATCH
// ============================================================================
//
// Members declared in the protocol body are REQUIREMENTS — customization points.
// Calls through `any Demo` dispatch DYNAMICALLY via the witness table, so a
// conformer's own implementation wins even when the static type is `any Demo`.
//
// Members declared ONLY in an extension are dispatched STATICALLY: the call
// site uses whatever the static type knows. A conformer may define a member
// with the same name, but through `any Demo` the extension's version always
// wins — it's shadowing, not overriding, and the compiler won't warn.
//
// Rule of thumb:
//   - Requirement + extension default  → behavior conformers may customize
//   - Extension-only member            → shared logic identical for all conformers
//
// ============================================================================

/// The Demo protocol
protocol Demo {
    /// Run the demo - requirement
    func demo()

    /// The name of the demo - requirement - dynamically dispatched
    var name: String { get }
}

/// Members below are extension-only: shared defaults dispatched statically.
/// Promote 'name' or 'title' into the protocol above to make them overridable.
extension Demo {
    /// Default name - the name of the concrete demo type
    var name: String {
        return String(describing: type(of: self))
    }

    /// Default title - same as name — statically dispatched, not overridable via 'any Demo'
    func title() -> String {
        return "==========Running demo: \(self.name)=========="
    }
}
