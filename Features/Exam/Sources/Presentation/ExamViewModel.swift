import Ajustes
import Combine

@MainActor
public final class ExamViewModel: ObservableObject {
    public typealias SubmitExamAction = @MainActor ([ExamAnswer]) async -> Void

    public let exam: Exam?
    @Published public private(set) var currentQuestionIndex = 0
    @Published private var selectedOptionIDs: [String: String] = [:]
    @Published public private(set) var isLoading = false

    private let onSubmitExam: SubmitExamAction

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

        return exam.questions.allSatisfy { question in
            guard let selectedOptionID = selectedOptionIDs[question.id] else {
                return false
            }
            return question.options.contains { $0.id == selectedOptionID }
        }
    }

    public init(exam: Exam?, onSubmitExam: @escaping SubmitExamAction) {
        self.exam = exam
        self.onSubmitExam = onSubmitExam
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
        guard currentQuestionIndex > 0, !isLoading else {
            return
        }

        currentQuestionIndex -= 1
    }

    public func nextQuestion() {
        guard
            let exam,
            currentQuestionIndex < exam.questions.count - 1,
            !isLoading
        else {
            return
        }

        currentQuestionIndex += 1
    }

    public func submitExam() async {
        guard canSubmit, let exam else {
            return
        }

        let answers = exam.questions.compactMap { question in
            selectedOptionIDs[question.id].map {
                ExamAnswer(questionID: question.id, selectedOptionID: $0)
            }
        }

        guard answers.count == exam.questions.count else {
            return
        }

        isLoading = true
        defer { isLoading = false }
        await onSubmitExam(answers)
    }
}
