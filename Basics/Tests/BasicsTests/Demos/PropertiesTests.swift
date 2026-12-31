import Synchronization
import Testing

@testable import Basics

@Test
func cuboidVolumeIsComputed() {
    var cuboid = Cuboid(width: 12, height: 4, depth: 9)

    #expect(cuboid.volume == 432)

    cuboid.width = 10
    #expect(cuboid.volume == 360)
}

@Test
func stepCounterUpdatesSteps() {
    let counter = StepCounter()

    #expect(counter.steps == 0)

    counter.steps = 100
    #expect(counter.steps == 100)

    counter.steps = 250
    #expect(counter.steps == 250)
}

@Test
func dataManagerReturnsData() {
    let manager = DataManager()

    #expect(manager.data == ["alpha", "beta", "gamma"])
    #expect(manager.data == ["alpha", "beta", "gamma"])
}

@Test
func audioChannelIncrementsSharedCounter() {
    let before = AudioChannel.counter.withLock { $0 }

    _ = AudioChannel()
    _ = AudioChannel()

    #expect(AudioChannel.counter.withLock { $0 } - before == 2)
}

@Test
func smallRectangleClampsNegativeWidth() {
    var rectangle = SmallRectangle(width: 5)

    #expect(rectangle.width == 5)

    rectangle.width = -10
    #expect(rectangle.width == 0)
}

@Test
func nonNegativeClampsOnInit() {
    #expect(SmallRectangle(width: -3).width == 0)
}
