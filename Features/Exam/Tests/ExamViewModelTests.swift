import Ajustes
import XCTest
@testable import Exam

@MainActor
final class ExamViewModelTests: XCTestCase {
    func testSubmitSendsSelectedOptionsForEveryQuestion() async {
        var submittedAnswers: [ExamAnswer]?
        let viewModel = ExamViewModel(exam: makeExam()) { answers in
            submittedAnswers = answers
        }

        XCTAssertFalse(viewModel.canSubmit)
        viewModel.selectOption("invalid-option")
        XCTAssertFalse(viewModel.canSubmit)

        viewModel.selectOption("q1-a")
        viewModel.nextQuestion()
        viewModel.selectOption("q2-b")

        XCTAssertTrue(viewModel.canSubmit)
        await viewModel.submitExam()

        XCTAssertEqual(
            submittedAnswers,
            [
                ExamAnswer(questionID: "q1", selectedOptionID: "q1-a"),
                ExamAnswer(questionID: "q2", selectedOptionID: "q2-b"),
            ]
        )
        XCTAssertFalse(viewModel.isLoading)
    }

    private func makeExam() -> Exam {
        Exam(
            id: "exam-1",
            topic: "Swift",
            difficulty: "intermediate",
            language: .english,
            questions: [
                Question(
                    id: "q1",
                    statement: "Question 1",
                    options: [
                        AnswerOption(id: "q1-a", text: "A"),
                        AnswerOption(id: "q1-b", text: "B"),
                    ]
                ),
                Question(
                    id: "q2",
                    statement: "Question 2",
                    options: [
                        AnswerOption(id: "q2-a", text: "A"),
                        AnswerOption(id: "q2-b", text: "B"),
                    ]
                ),
            ]
        )
    }
}
