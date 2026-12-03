import Combine
import Foundation

@MainActor
public final class AjustesViewModel: ObservableObject {
    public enum Screen: Equatable {
        case configuration
        case exam
        case results
    }

    @Published public var topic = "Swift"
    @Published public var difficulty = "intermediate"
    @Published public var languageCode = "es"
    @Published public private(set) var screen = Screen.configuration
    @Published public private(set) var exam: Exam?
    @Published public private(set) var examResult: ExamResult?
    @Published public private(set) var currentQuestionIndex = 0
    @Published public private(set) var selectedOptionIDs: [String: String] = [:]
    @Published public private(set) var isLoading = false
    @Published public var errorMessage: String?

    private let repository: ExamRepository

    public var canGenerate: Bool {
        !topic.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !isLoading
    }

    public var currentQuestion: Question? {
        guard
            let exam,
            exam.questions.indices.contains(currentQuestionIndex)
        else {
            return nil
        }

        return exam.questions[currentQuestionIndex]
    }

    public var isLastQuestion: Bool {
        guard let exam else {
            return false
        }

        return currentQuestionIndex == exam.questions.count - 1
    }

    public var canSubmit: Bool {
        guard let exam, !exam.questions.isEmpty, !isLoading else {
            return false
        }

        return exam.questions.allSatisfy { selectedOptionIDs[$0.id] != nil }
    }

    public init() {
        repository = AjustesAssembly.makeRepository()
    }

    public init(repository: ExamRepository) {
        self.repository = repository
    }

    public func generateExam() async {
        guard canGenerate else {
            return
        }

        errorMessage = nil
        isLoading = true
        defer { isLoading = false }

        do {
            let generatedExam = try await repository.generateExam(
                topic: topic.trimmingCharacters(in: .whitespacesAndNewlines),
                difficulty: difficulty,
                language: languageCode
            )
            exam = generatedExam
            examResult = nil
            currentQuestionIndex = 0
            selectedOptionIDs = [:]
            screen = .exam
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    public func selectOption(_ optionID: String) {
        guard
            let question = currentQuestion,
            question.options.contains(where: { $0.id == optionID })
        else {
            return
        }

        selectedOptionIDs[question.id] = optionID
    }

    public func selectedOptionID(for questionID: String) -> String? {
        selectedOptionIDs[questionID]
    }

    public func previousQuestion() {
        guard currentQuestionIndex > 0 else {
            return
        }

        currentQuestionIndex -= 1
    }

    public func nextQuestion() {
        guard
            let exam,
            currentQuestionIndex < exam.questions.count - 1
        else {
            return
        }

        currentQuestionIndex += 1
    }

    public func submitExam() async {
        guard let exam, canSubmit else {
            errorMessage = "Responde todas las preguntas antes de finalizar el examen."
            return
        }

        let answers = exam.questions.compactMap { question in
            selectedOptionIDs[question.id].map {
                ExamAnswer(questionID: question.id, selectedOptionID: $0)
            }
        }

        guard answers.count == exam.questions.count else {
            errorMessage = "No se pudieron preparar todas las respuestas del examen."
            return
        }

        errorMessage = nil
        isLoading = true
        defer { isLoading = false }

        do {
            try await repository.submitExam(examID: exam.id, answers: answers)
            examResult = try await repository.fetchExamResult(examID: exam.id)
            screen = .results
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    public func clearError() {
        errorMessage = nil
    }
}
