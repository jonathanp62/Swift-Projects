// ErrorHandlingTests.swift  0.1.0   12/22/2026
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
func sendReturnsJobSent() throws {
    let response = try ErrorHandling().send(job: 1040, toPrinter: "Bi Sheng")

    #expect(response == "Job sent")
}

@Test(arguments: [
    ("Never Has Toner", PrinterError.noToner),
    ("Flames", PrinterError.onFire),
])
func sendThrowsPrinterError(printerName: String, expected: PrinterError) {
    #expect(throws: expected) {
        try ErrorHandling().send(job: 1041, toPrinter: printerName)
    }
}

@Test
func sendWithTryQuestionMarkReturnsNilOnFailure() {
    let result = try? ErrorHandling().send(job: 1885, toPrinter: "Never Has Toner")

    #expect(result == nil)
}

@Test
func sendWithTryQuestionMarkReturnsValueOnSuccess() {
    let result = try? ErrorHandling().send(job: 1884, toPrinter: "Mergenthaler")

    #expect(result == "Job sent")
}

@Test(arguments: [
    (PrinterError.outOfPaper, "The printer is out of paper. Please load more and try again."),
    (PrinterError.noToner, "The printer is out of toner. Please replace the toner cartridge."),
    (PrinterError.onFire, "Emergency! The printer is on fire!"),
])
func printerErrorHasDescription(error: PrinterError, expected: String) {
    #expect(error.errorDescription == expected)
}
