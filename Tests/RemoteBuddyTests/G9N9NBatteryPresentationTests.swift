import Testing
@testable import RemoteBuddy

@Suite("G9N9N battery display")
struct G9N9NBatteryPresentationTests {
    @Test(arguments: [0, 1, 50, 100])
    func displaysActualBatteryReadingsIncludingEmptyBattery(level: Int) {
        #expect(RemoteBatteryPresentationPolicy.shouldShowBattery(
            model: .chromecastVoiceRemote, hidVersion: nil, level: level, powerState: nil))
    }
    @Test func absentBatteryReadingDoesNotShowAnInventedPercentage() {
        #expect(!RemoteBatteryPresentationPolicy.shouldShowBattery(
            model: .chromecastVoiceRemote, hidVersion: nil, level: nil, powerState: nil))
    }
    @Test(arguments: [0, 88, 100])
    func hidVersion011BHidesItsFixedBatteryReading(level: Int) {
        #expect(!RemoteBatteryPresentationPolicy.shouldShowBattery(
            model: .chromecastVoiceRemote, hidVersion: 0x011B, level: level, powerState: nil))
    }
    @Test func hidVersion0110StillDisplaysItsBatteryReading() {
        #expect(RemoteBatteryPresentationPolicy.shouldShowBattery(
            model: .chromecastVoiceRemote, hidVersion: 0x0110, level: 88, powerState: nil))
        #expect(!RemoteBatteryPresentationPolicy.shouldShowBattery(
            model: .chromecastVoiceRemote, hidVersion: 0x0110, level: nil, powerState: nil))
    }
    @Test func otherModelsIgnoreTheG9N9NHIDVersionException() {
        for model in RemoteModel.allCases where !model.isChromecastRemote {
            for level in [nil, 88] as [Int?] {
                #expect(
                    RemoteBatteryPresentationPolicy.shouldShowBattery(
                        model: model, hidVersion: 0x011B, level: level, powerState: nil)
                        == RemoteBatteryPresentationPolicy.shouldShowBattery(
                            model: model, hidVersion: nil, level: level, powerState: nil))
            }
        }
    }
}
