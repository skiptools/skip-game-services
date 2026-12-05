// Copyright 2026 Skip

import Testing
import OSLog
import Foundation
@testable import SkipGameServices

let logger: Logger = Logger(subsystem: "SkipGameServices", category: "Tests")

@Suite struct SkipGameServicesTests {

    @Test @MainActor func skipGameServices() throws {
        logger.log("running testSkipGameServices")
        #expect(1 + 2 == 3, "basic test")
        #expect(sharedGameServices() === sharedGameServices())
    }

    /// Android instrumented tests don't run on the main looper, even when marked `@MainActor`, but SkipUI's `UIApplication.shared` (which `SkipGameServices` uses) must first be created on the main thread.
    @MainActor func sharedGameServices() -> SkipGameServices {
        #if SKIP
        if android.os.Looper.myLooper() != android.os.Looper.getMainLooper() {
            var gameServices: SkipGameServices? = nil
            androidx.test.platform.app.InstrumentationRegistry.getInstrumentation().runOnMainSync {
                gameServices = SkipGameServices.shared
            }
            return gameServices!
        }
        #endif
        return SkipGameServices.shared
    }

    @Test func decodeType() throws {
        // load the TestData.json file from the Resources folder and decode it into a struct
        let resourceURL: URL = try #require(Bundle.module.url(forResource: "TestData", withExtension: "json"))
        let testData = try JSONDecoder().decode(TestData.self, from: Data(contentsOf: resourceURL))
        #expect(testData.testModuleName == "SkipGameServices")
    }

}

struct TestData : Codable, Hashable {
    var testModuleName: String
}
