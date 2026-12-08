import XCTest
@testable import Configuration

@MainActor
final class ConfigurationSettingsViewModelTests: XCTestCase {
    func testInitialSettingsMatchTheDesignDefaults() {
        let viewModel = ConfigurationSettingsViewModel { _, _, _ in }

        XCTAssertEqual(viewModel.topic, "Swift")
        XCTAssertEqual(viewModel.difficulty, "intermediate")
        XCTAssertEqual(viewModel.languageCode, "es")
        XCTAssertTrue(viewModel.canGenerate)
    }

    func testGeneratePassesSelectedSettingsToFlow() async {
        var receivedSettings: (topic: String, difficulty: String, language: String)?
        let viewModel = ConfigurationSettingsViewModel { topic, difficulty, language in
            receivedSettings = (topic, difficulty, language)
        }
        viewModel.topic = "SwiftUI"
        viewModel.difficulty = "advanced"
        viewModel.languageCode = "en"

        await viewModel.generateExam()

        XCTAssertEqual(receivedSettings?.topic, "SwiftUI")
        XCTAssertEqual(receivedSettings?.difficulty, "advanced")
        XCTAssertEqual(receivedSettings?.language, "en")
        XCTAssertFalse(viewModel.isLoading)
    }
}
