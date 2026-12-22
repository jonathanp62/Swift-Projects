// (#)ErrorHandling.swift  0.1.0   12/22/2026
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

/// Error Handling
struct ErrorHandling: Demo {
    /// Run the demo
    func demo() {
        do {
            let jobSentResponse = try self.send(job: 1040, toPrinter: "Bi Sheng")
            
            print(jobSentResponse)  // Job sent
            
            let _ = try self.send(job: 1041, toPrinter: "Never Has Toner")
        } catch {
            print(error.localizedDescription)    // The printer is out of toner. Please replace...
        }
        
        do {
            let _ = try self.send(job: 1042, toPrinter: "Flames")
        } catch let printerError as PrinterError where printerError == .onFire {
            print("Printer catastrophe: \(printerError.localizedDescription)")
        } catch let printerError as PrinterError {
            print("Printer error: \(printerError.localizedDescription)")
        } catch {
            print(error.localizedDescription)
        }
        
        // Use try? to convert the result to an optional
        
        let printerSuccess = try? self.send(job: 1884, toPrinter: "Mergenthaler")
        let printerFailure = try? self.send(job: 1885, toPrinter: "Never Has Toner")
                
        if let success = printerSuccess {
            print(success)  // Job sent
        }

        if let failure = printerFailure {
            print(failure)  // Nothing prints
        }
    }

    /// Send a job to the printer
    /// - Parameters:
    ///   - job: The job number
    ///   - printerName: The name of the printer
    /// - Returns: The string "Job sent"
    /// - Throws: A printer error if the printer is on fire or is out of toner
    internal func send(job: Int, toPrinter printerName: String) throws -> String {
        // Execute before the function returns, regardless of whether an error is thrown
        
        defer {
            print("End of print job")   // Prints 5 times
        }
        
        if printerName == "Never Has Toner" {
            throw PrinterError.noToner
        }

        if printerName == "Flames" {
            throw PrinterError.onFire
        }

        return "Job sent"
    }
}

/// The printer error enumeration
enum PrinterError: Error, LocalizedError {
    case outOfPaper
    case noToner
    case onFire
    
    var errorDescription: String {
        switch self {
            case .outOfPaper:
                return "The printer is out of paper. Please load more and try again."
            case .noToner:
                return "The printer is out of toner. Please replace the toner cartridge."
            case .onFire:
                return "Emergency! The printer is on fire!"
        }
    }

}
