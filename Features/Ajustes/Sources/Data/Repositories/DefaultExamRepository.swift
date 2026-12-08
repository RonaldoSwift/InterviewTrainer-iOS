import Foundation

final class DefaultExamRepository: ExamRepository {
    private let apiService: ExamAPIService

    init(apiService: ExamAPIService) {
        self.apiService = apiService
    }

    func generateExam(topic: String, difficulty: String, language: String) async throws -> Exam {
        let response = try await apiService.createExam(
            CreateExamRequestDTO(
                examID: UUID(),
                topic: topic,
                difficulty: difficulty,
                language: language
            )
        )

        return try mapExam(response)
    }

    func submitExam(examID: String, answers: [ExamAnswer]) async throws {
        let id = try parseExamID(examID)
        for answer in answers {
            _ = try await apiService.submitAnswer(
                examID: id,
                answer: AnswerRequestDTO(
                    questionID: answer.questionID,
                    optionID: answer.selectedOptionID
                )
            )
        }
    }

    func fetchExamResult(examID: String) async throws -> ExamResult {
        let id = try parseExamID(examID)
        let exam = try await apiService.fetchExam(examID: id)
        let summary = try await apiService.fetchExamSummary(examID: id)
        let questionIDs = Set(exam.questions.map(\.questionID))
        let answeredQuestionIDs = Set(exam.answers.map(\.questionID))

        guard
            exam.examID == id,
            summary.examID == id,
            summary.status == .completed,
            summary.totalQuestions == exam.questions.count,
            summary.answeredQuestions == summary.totalQuestions,
            exam.answers.count == summary.answeredQuestions,
            questionIDs.count == exam.questions.count,
            answeredQuestionIDs.count == exam.answers.count,
            answeredQuestionIDs == questionIDs,
            exam.answers.allSatisfy({
                $0.isCorrect == ($0.optionID == $0.correctOptionID)
            })
        else {
            throw ExamAPIError.inconsistentResult
        }

        let results = exam.answers.map {
            QuestionResult(
                questionID: $0.questionID,
                selectedOptionID: $0.optionID,
                correctOptionID: $0.correctOptionID,
                explanation: $0.explanation
            )
        }
        let result = ExamResult(
            examID: exam.examID.uuidString,
            score: summary.percentage,
            results: results
        )

        guard result.correctAnswers == summary.correctAnswers else {
            throw ExamAPIError.inconsistentResult
        }

        return result
    }

    private func mapExam(_ response: ExamCreateResponseDTO) throws -> Exam {
        Exam(
            id: response.examID.uuidString,
            topic: response.topic,
            difficulty: response.difficulty,
            language: try mapLanguage(response.language),
            questions: response.questions.map { question in
                Question(
                    id: question.questionID,
                    statement: question.text,
                    options: question.options.map {
                        AnswerOption(id: $0.optionID, text: $0.text)
                    }
                )
            }
        )
    }

    private func parseExamID(_ value: String) throws -> UUID {
        guard let examID = UUID(uuidString: value) else {
            throw ExamAPIError.invalidExamID(value)
        }
        return examID
    }

    private func mapLanguage(_ language: String) throws -> ExamLanguage {
        let normalizedLanguage = language
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .lowercased()
        let languageIdentifier = normalizedLanguage
            .split(separator: "-", maxSplits: 1)
            .first
            .map(String.init) ?? normalizedLanguage

        switch languageIdentifier {
        case "es", "español", "spanish":
            return .spanish
        case "en", "english", "inglés":
            return .english
        default:
            throw ExamAPIError.unsupportedLanguage(language)
        }
    }
}
