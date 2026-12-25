import Testing

@testable import Basics

@Test
func subscriptGetReturnsTask() {
    let tasks = DailyTasks()

    #expect(tasks[0] == "Walk dog")
    #expect(tasks[1] == "Write code")
    #expect(tasks[4] == "Watch TV")
}

@Test
func subscriptSetUpdatesTask() {
    var tasks = DailyTasks()

    tasks[1] = "Workout"

    #expect(tasks[1] == "Workout")
    #expect(tasks[0] == "Walk dog")
}

@Test
func subscriptSetAtCountAppends() {
    var tasks = DailyTasks()

    tasks[5] = "Sleep"

    #expect(tasks[5] == "Sleep")
    #expect(Array(tasks).count == 6)
}

@Test
func sequenceIteratesAllTasks() {
    let tasks = DailyTasks()

    #expect(Array(tasks) == ["Walk dog", "Write code", "Read book", "Meditate", "Watch TV"])
}

@Test
func sequenceProvidesMapForFree() {
    var tasks = DailyTasks()

    tasks[1] = "Workout"
    tasks[5] = "Sleep"

    #expect(tasks.map { $0.uppercased() } == [
        "WALK DOG", "WORKOUT", "READ BOOK", "MEDITATE", "WATCH TV", "SLEEP",
    ])
}

@Test(arguments: [
    (3, 5, 15),
    (3, 0, 0),
    (3, -2, -6),
    (7, 4, 28),
    (12, 12, 144),
])
func timesTableReturnsMultiple(multiplier: Int, index: Int, expected: Int) {
    #expect(TimesTable(multiplier: multiplier)[index] == expected)
}
