import Foundation
import Testing
@testable import QuietControl

@Test @MainActor func switchingHeadphonesInvalidatesLoadedState() throws {
    let model = HeadphoneModel(demo: true)
    try model.loadDemo()
    model.connected = true
    model.name = "First headphones"
    model.error = "Previous error"

    model.selectedID = "Another headphone"

    #expect(model.devices.isEmpty)
    #expect(!model.connected)
    #expect(model.battery == nil)
    #expect(model.error == nil)
    #expect(model.name != "First headphones")
}

@Test @MainActor func demoAliasesStaySeparateFromPreferences() throws {
    let suite = "QuietControlTests.\(UUID().uuidString)"
    let defaults = try #require(UserDefaults(suiteName: suite))
    defer { defaults.removePersistentDomain(forName: suite) }
    let address = "02:00:00:00:00:01"
    defaults.set([address: "Private alias"], forKey: "deviceAliases")
    let model = HeadphoneModel(demo: true, defaults: defaults)
    try model.loadDemo()
    let device = try #require(model.devices.first)
    #expect(model.alias(device).isEmpty)
    model.setAlias("Preview alias", for: device)
    #expect(model.displayName(device) == "Preview alias")
    #expect(defaults.dictionary(forKey: "deviceAliases")?[address] as? String == "Private alias")
    model.setAlias("", for: device)
    #expect(model.displayName(device) == device.name)
}

@Test func scanPrefersAConnectedHeadset() {
    let off = HeadphoneChoice(id: "02-00-00-00-00-01", name: "QC35 II", isConnected: false)
    let on = HeadphoneChoice(id: "02-00-00-00-00-02", name: "QC35 II", isConnected: true)
    #expect(HeadphoneChoice.selection(keeping: "", in: [off, on]) == on.id)
    #expect(HeadphoneChoice.selection(keeping: off.id, in: [off, on]) == on.id)
    #expect(HeadphoneChoice.selection(keeping: off.id, in: [off]) == off.id)
    #expect(HeadphoneChoice.selection(keeping: "gone", in: []) == "")
}

@Test func duplicateHeadsetNamesShowTheirAddress() {
    let labels = HeadphoneChoice.labels([
        HeadphoneChoice(id: "02-00-00-00-00-01", name: "QC35 II", isConnected: false),
        HeadphoneChoice(id: "02-00-00-00-00-02", name: "QC35 II", isConnected: true),
        HeadphoneChoice(id: "aa-bb-cc-dd-ee-ff", name: "Office", isConnected: true)
    ])
    #expect(labels["02-00-00-00-00-01"] == "QC35 II (02:00:00:00:00:01) — not connected")
    #expect(labels["02-00-00-00-00-02"] == "QC35 II (02:00:00:00:00:02)")
    #expect(labels["aa-bb-cc-dd-ee-ff"] == "Office")
}
