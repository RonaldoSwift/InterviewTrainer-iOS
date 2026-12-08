import Combine
import Foundation

@MainActor
public final class ConfigurationSettingsViewModel: ObservableObject {
    public typealias GenerateExamAction = @MainActor (String, String, String) async -> Void

    @Published public var topic = "Swift"
    @Published public var difficulty = "intermediate"
    @Published public var languageCode = "es"
    @Published public private(set) var isLoading = false

    private let onGenerateExam: GenerateExamAction

    public var canGenerate: Bool {
        !topic.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !isLoading
    }

    public init(onGenerateExam: @escaping GenerateExamAction) {
        self.onGenerateExam = onGenerateExam
    }

    public func generateExam() async {
        guard canGenerate else {
            return
        }

        isLoading = true
        defer { isLoading = false }
        await onGenerateExam(topic, difficulty, languageCode)
    }
}
