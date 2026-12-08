import Combine
import Foundation

@MainActor
public final class AjustesViewModel: ObservableObject {
    public enum Screen: Equatable {
        case configuration
        case exam
        case results
    }

    @Published public private(set) var screen = Screen.configuration
    @Published public private(set) var exam: Exam?
    @Published public private(set) var examResult: ExamResult?
    @Published public private(set) var isLoading = false
    @Published public var errorMessage: String?

    private let repository: ExamRepository

    public init() {
        repository = AjustesAssembly.makeRepository()
    }

    public init(repository: ExamRepository) {
        self.repository = repository
    }

    public func generateExam(topic: String, difficulty: String, language: String) async {
        guard !isLoading else {
            return
        }
        let trimmedTopic = topic.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedTopic.isEmpty else {
            errorMessage = "Selecciona un tema para generar el examen."
            return
        }

        errorMessage = nil
        isLoading = true
        defer { isLoading = false }

        do {
            let generatedExam = try await repository.generateExam(
                topic: trimmedTopic,
                difficulty: difficulty,
                language: language
            )
            exam = generatedExam
            examResult = nil
            screen = .exam
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    public func submitExam(answers: [ExamAnswer]) async {
        guard !isLoading else {
            return
        }
        guard let exam else {
            errorMessage = "No se encontró el examen que se debe enviar."
            return
        }

        guard answersAreValid(answers, for: exam) else {
            errorMessage = "Responde todas las preguntas antes de finalizar el examen."
            return
        }

        await submit(answers, for: exam)
    }

    private func submit(_ answers: [ExamAnswer], for exam: Exam) async {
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

    private func answersAreValid(_ answers: [ExamAnswer], for exam: Exam) -> Bool {
        guard
            answers.count == exam.questions.count,
            Set(answers.map(\.questionID)).count == answers.count
        else {
            return false
        }

        return exam.questions.allSatisfy { question in
            guard let answer = answers.first(where: { $0.questionID == question.id }) else {
                return false
            }
            return question.options.contains { $0.id == answer.selectedOptionID }
        }
    }

    public func clearError() {
        errorMessage = nil
    }
}
