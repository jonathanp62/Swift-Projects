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
