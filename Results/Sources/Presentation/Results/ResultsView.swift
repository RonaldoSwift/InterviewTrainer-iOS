import Ajustes
import SwiftUI

public struct ResultsView: View {
    @Environment(\.dismiss) private var dismiss
    @ObservedObject private var viewModel: AjustesViewModel
    @State private var isSummaryPresented = false
    @State private var isHistoryAlertPresented = false

    public init(viewModel: AjustesViewModel) {
        _viewModel = ObservedObject(wrappedValue: viewModel)
    }

    public var body: some View {
        Group {
            if let result = viewModel.examResult {
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        scoreCard(for: result)

                        HStack(spacing: 16) {
                            metricCard(
                                count: result.correctAnswers,
                                title: ResultsStrings.Results.correctAnswers,
                                symbol: "checkmark",
                                iconColor: ResultsPalette.success,
                                iconBackground: ResultsPalette.successBackground
                            )
                            metricCard(
                                count: result.incorrectAnswers,
                                title: ResultsStrings.Results.incorrectAnswers,
                                symbol: "xmark",
                                iconColor: ResultsPalette.failure,
                                iconBackground: ResultsPalette.failureBackground
                            )
                        }

                        actionButton(
                            title: ResultsStrings.Results.home,
                            symbol: nil,
                            isPrimary: true
                        ) {
                            dismiss()
                        }

                        actionButton(
                            title: ResultsStrings.Results.summary,
                            symbol: "doc.text",
                            isPrimary: false
                        ) {
                            isSummaryPresented = true
                        }

                        actionButton(
                            title: ResultsStrings.Results.history,
                            symbol: "clock.arrow.circlepath",
                            isPrimary: false
                        ) {
                            isHistoryAlertPresented = true
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 16)
                    .padding(.bottom, 24)
                }
                .background(ResultsPalette.canvas.ignoresSafeArea())
                .sheet(isPresented: $isSummaryPresented) {
                    if let exam = viewModel.exam, let result = viewModel.examResult {
                        summarySheet(exam: exam, result: result)
                    }
                }
                .alert(
                    ResultsStrings.Results.History.unavailableTitle,
                    isPresented: $isHistoryAlertPresented
                ) {
                    Button(ResultsStrings.Results.History.close, role: .cancel) {}
                } message: {
                    Text(ResultsStrings.Results.History.unavailableMessage)
                }
            } else {
                Text(ResultsStrings.Results.missing)
                    .font(.system(size: 16, design: .serif))
                    .foregroundStyle(ResultsPalette.primaryText)
                    .padding()
            }
        }
    }

    private func scoreCard(for result: ExamResult) -> some View {
        VStack(spacing: 14) {
            scoreRing(for: result)

            Text(levelTitle(for: result.score))
                .font(.system(size: 13, weight: .medium, design: .serif))
                .foregroundStyle(ResultsPalette.levelText)
                .padding(.horizontal, 18)
                .padding(.vertical, 5)
                .background(ResultsPalette.levelBackground, in: Capsule())

            HStack(alignment: .firstTextBaseline, spacing: 7) {
                Text("\(Int(result.score.rounded()))")
                    .font(.system(size: 31, weight: .bold, design: .serif))
                    .foregroundStyle(ResultsPalette.primaryText)
                Text(ResultsStrings.Results.scoreOutOfLabel)
                    .font(.system(size: 16, weight: .semibold, design: .serif))
                    .foregroundStyle(ResultsPalette.primaryText)
            }

            Text(encouragement(for: result.score))
                .font(.system(size: 14, design: .serif))
                .foregroundStyle(ResultsPalette.primaryText)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 24)
        .padding(.vertical, 20)
        .background(.white, in: RoundedRectangle(cornerRadius: 16))
    }

    private func scoreRing(for result: ExamResult) -> some View {
        let score = min(max(result.score, 0), 100)

        return ZStack {
            Circle()
                .stroke(ResultsPalette.ringTrack, lineWidth: 9)

            Circle()
                .trim(from: 0, to: score / 100)
                .stroke(
                    ResultsPalette.blue,
                    style: StrokeStyle(lineWidth: 9, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))

            VStack(spacing: 1) {
                Text(ResultsStrings.Results.scorePercentage(Int(score.rounded())))
                    .font(.system(size: 24, weight: .bold, design: .serif))
                    .foregroundStyle(ResultsPalette.blue)
                Text(ResultsStrings.Results.performance)
                    .font(.system(size: 10, weight: .medium, design: .serif))
                    .foregroundStyle(ResultsPalette.primaryText)
            }
        }
        .frame(width: 122, height: 122)
        .accessibilityElement(children: .combine)
    }

    private func metricCard(
        count: Int,
        title: String,
        symbol: String,
        iconColor: Color,
        iconBackground: Color
    ) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(systemName: symbol)
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(iconColor)
                .frame(width: 40, height: 40)
                .background(iconBackground, in: Circle())

            Text("\(count)")
                .font(.system(size: 24, weight: .bold, design: .serif))
                .foregroundStyle(ResultsPalette.primaryText)

            Text(title)
                .font(.system(size: 13, design: .serif))
                .foregroundStyle(ResultsPalette.primaryText)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, minHeight: 116, alignment: .leading)
        .padding(16)
        .background(.white, in: RoundedRectangle(cornerRadius: 16))
    }

    private func actionButton(
        title: String,
        symbol: String?,
        isPrimary: Bool,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            HStack(spacing: 9) {
                if let symbol {
                    Image(systemName: symbol)
                        .font(.system(size: 15, weight: .semibold))
                }
                Text(title)
                    .font(.system(size: 14, weight: .bold, design: .serif))
            }
            .foregroundStyle(isPrimary ? .white : ResultsPalette.blue)
            .frame(maxWidth: .infinity)
            .frame(height: 48)
            .background(
                isPrimary ? ResultsPalette.blue : ResultsPalette.secondaryButton,
                in: RoundedRectangle(cornerRadius: 12)
            )
        }
        .buttonStyle(.plain)
    }

    private func summarySheet(exam: Exam, result: ExamResult) -> some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 12) {
                    ForEach(Array(exam.questions.enumerated()), id: \.element.id) { item in
                        if let questionResult = result.results.first(
                            where: { $0.questionID == item.element.id }
                        ) {
                            questionReview(
                                item.element,
                                number: item.offset + 1,
                                result: questionResult
                            )
                        }
                    }
                }
                .padding(16)
            }
            .background(ResultsPalette.canvas.ignoresSafeArea())
            .navigationTitle(ResultsStrings.Results.Summary.title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button(ResultsStrings.Results.Summary.close) {
                        isSummaryPresented = false
                    }
                }
            }
        }
    }

    private func questionReview(
        _ question: Question,
        number: Int,
        result: QuestionResult
    ) -> some View {
        let selectedOption = question.options.first {
            $0.id == result.selectedOptionID
        }?.text ?? result.selectedOptionID
        let correctOption = question.options.first {
            $0.id == result.correctOptionID
        }?.text ?? result.correctOptionID

        return VStack(alignment: .leading, spacing: 8) {
            Text(ResultsStrings.Results.Summary.question(number, question.statement))
                .font(.system(size: 17, weight: .bold, design: .serif))
                .foregroundStyle(ResultsPalette.primaryText)

            Text(
                result.isCorrect
                    ? ResultsStrings.Results.Summary.correct
                    : ResultsStrings.Results.Summary.incorrect
            )
            .font(.system(size: 14, weight: .semibold, design: .serif))
            .foregroundStyle(result.isCorrect ? ResultsPalette.success : ResultsPalette.failure)

            Text(ResultsStrings.Results.Summary.yourAnswer(selectedOption))
                .font(.system(size: 14, design: .serif))
                .foregroundStyle(ResultsPalette.primaryText)

            Text(ResultsStrings.Results.Summary.correctAnswer(correctOption))
                .font(.system(size: 14, design: .serif))
                .foregroundStyle(ResultsPalette.primaryText)

            Text(ResultsStrings.Results.Summary.explanation(result.explanation))
                .font(.system(size: 14, design: .serif))
                .foregroundStyle(ResultsPalette.secondaryText)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(.white, in: RoundedRectangle(cornerRadius: 14))
    }

    private func levelTitle(for score: Double) -> String {
        if score >= 80 {
            return ResultsStrings.Results.Level.solid
        }
        if score >= 60 {
            return ResultsStrings.Results.Level.progress
        }
        return ResultsStrings.Results.Level.starting
    }

    private func encouragement(for score: Double) -> String {
        if score >= 80 {
            return ResultsStrings.Results.Encouragement.solid
        }
        if score >= 60 {
            return ResultsStrings.Results.Encouragement.progress
        }
        return ResultsStrings.Results.Encouragement.starting
    }
}

private enum ResultsPalette {
    static let canvas = Color(red: 0.965, green: 0.973, blue: 0.992)
    static let blue = Color(red: 0.02, green: 0.34, blue: 0.71)
    static let ringTrack = Color(red: 0.85, green: 0.90, blue: 0.98)
    static let primaryText = Color(red: 0.08, green: 0.14, blue: 0.22)
    static let secondaryText = Color(red: 0.30, green: 0.34, blue: 0.41)
    static let secondaryButton = Color(red: 0.93, green: 0.95, blue: 0.99)
    static let levelBackground = Color(red: 0.70, green: 0.96, blue: 0.86)
    static let levelText = Color(red: 0.08, green: 0.40, blue: 0.29)
    static let successBackground = Color(red: 0.72, green: 0.96, blue: 0.87)
    static let success = Color(red: 0.03, green: 0.42, blue: 0.31)
    static let failureBackground = Color(red: 1.0, green: 0.90, blue: 0.90)
    static let failure = Color(red: 0.76, green: 0.10, blue: 0.17)
}
