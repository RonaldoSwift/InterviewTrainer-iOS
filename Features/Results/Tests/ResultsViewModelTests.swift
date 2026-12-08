import Ajustes
import XCTest
@testable import Results

@MainActor
final class ResultsViewModelTests: XCTestCase {
    func testResultMetricsAndProgressArePreparedForPresentation() {
        let result = ExamResult(
            examID: "exam-1",
            score: 120,
            results: [
                QuestionResult(
                    questionID: "q1",
                    selectedOptionID: "a",
                    correctOptionID: "a",
                    explanation: "Correct"
                ),
                QuestionResult(
                    questionID: "q2",
                    selectedOptionID: "b",
                    correctOptionID: "a",
                    explanation: "Incorrect"
                ),
            ]
        )
        let viewModel = ResultsViewModel(result: result)

        XCTAssertEqual(viewModel.correctAnswers, 1)
        XCTAssertEqual(viewModel.incorrectAnswers, 1)
        XCTAssertEqual(viewModel.roundedScore, 120)
        XCTAssertEqual(viewModel.scoreProgress, 1)
    }
}
