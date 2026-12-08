import SwiftUI

public struct RevisionRespuestasView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedFilter: ReviewFilter = .all

    private let questions = [
        ReviewQuestion(
            id: 1,
            category: RevisionRespuestasStrings.Review.Questions.architecture,
            promptPrefix: RevisionRespuestasStrings.Review.Questions.bffPrompt,
            promptHighlight: nil,
            promptSuffix: "",
            answer: RevisionRespuestasStrings.Review.Questions.bffAnswer,
            correctAnswer: nil,
            explanation: RevisionRespuestasStrings.Review.Questions.bffExplanation,
            isCorrect: true
        ),
        ReviewQuestion(
            id: 2,
            category: RevisionRespuestasStrings.Review.Questions.concurrency,
            promptPrefix: RevisionRespuestasStrings.Review.Questions.mainActorPromptPrefix,
            promptHighlight: RevisionRespuestasStrings.Review.Questions.mainActor,
            promptSuffix: RevisionRespuestasStrings.Review.Questions.mainActorPromptSuffix,
            answer: RevisionRespuestasStrings.Review.Questions.mainActorAnswer,
            correctAnswer: RevisionRespuestasStrings.Review.Questions.mainActorCorrectAnswer,
            explanation: RevisionRespuestasStrings.Review.Questions.mainActorExplanation,
            isCorrect: false
        ),
    ]

    private var correctCount: Int {
        questions.filter(\.isCorrect).count
    }

    private var filteredQuestions: [ReviewQuestion] {
        switch selectedFilter {
        case .all:
            return questions
        case .correct:
            return questions.filter(\.isCorrect)
        case .incorrect:
            return questions.filter { !$0.isCorrect }
        }
    }

    public init() {}

    public var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 16) {
                navigationHeader
                reviewSummary

                ForEach(filteredQuestions) { question in
                    questionCard(question)
                }

                Button {
                    dismiss()
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "arrow.left")
                            .font(.system(size: 14, weight: .semibold))
                        Text(RevisionRespuestasStrings.Review.backToSummary)
                            .font(.system(size: 14, weight: .bold))
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 48)
                    .background(
                        ReviewPalette.actionBlue,
                        in: RoundedRectangle(cornerRadius: 12)
                    )
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 16)
            .padding(.top, 8)
            .padding(.bottom, 24)
        }
        .background(ReviewPalette.canvas.ignoresSafeArea())
        .navigationBarHidden(true)
    }

    private var navigationHeader: some View {
        HStack {
            Button {
                dismiss()
            } label: {
                Image(systemName: "chevron.left")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(ReviewPalette.blue)
                    .frame(width: 32, height: 36, alignment: .leading)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel(RevisionRespuestasStrings.Review.back)

            Spacer()

            Text(RevisionRespuestasStrings.Review.title)
                .font(.system(size: 17, weight: .bold))
                .foregroundColor(ReviewPalette.primaryText)

            Spacer()

            Color.clear
                .frame(width: 32, height: 36)
        }
    }

    private var reviewSummary: some View {
        VStack(spacing: 14) {
            HStack(spacing: 10) {
                scoreRing

                VStack(alignment: .leading, spacing: 3) {
                    Text(RevisionRespuestasStrings.Review.correctCount(correctCount, questions.count))
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(ReviewPalette.primaryText)

                    Text(RevisionRespuestasStrings.Review.examDescription)
                        .font(.system(size: 12))
                        .foregroundColor(ReviewPalette.secondaryText)
                }

                Spacer(minLength: 0)

                Text(RevisionRespuestasStrings.Review.questionCount(questions.count))
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundColor(ReviewPalette.tagText)
                    .padding(.horizontal, 9)
                    .padding(.vertical, 6)
                    .background(ReviewPalette.tagBackground, in: Capsule())
            }

            HStack(spacing: 6) {
                ForEach(ReviewFilter.allCases) { filter in
                    filterButton(filter)
                }
            }
        }
        .padding(16)
        .background(.white, in: RoundedRectangle(cornerRadius: 15))
    }

    private var scoreRing: some View {
        ZStack {
            Circle()
                .stroke(ReviewPalette.ringTrack, lineWidth: 4)

            Circle()
                .trim(from: 0, to: Double(correctCount) / Double(questions.count))
                .stroke(
                    ReviewPalette.success,
                    style: StrokeStyle(lineWidth: 4, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))

            Text(
                RevisionRespuestasStrings.Review.scorePercentage(
                    Int((Double(correctCount) / Double(questions.count) * 100).rounded())
                )
            )
                .font(.system(size: 11, weight: .semibold))
                .foregroundColor(ReviewPalette.primaryText)
        }
        .frame(width: 42, height: 42)
        .accessibilityLabel(RevisionRespuestasStrings.Review.correctCount(correctCount, questions.count))
    }

    private func filterButton(_ filter: ReviewFilter) -> some View {
        let isSelected = selectedFilter == filter

        return Button {
            selectedFilter = filter
        } label: {
            Text(filter.title(count: count(for: filter)))
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(isSelected ? .white : ReviewPalette.secondaryText)
                .frame(maxWidth: .infinity)
                .frame(height: 36)
                .background(
                    isSelected ? ReviewPalette.blue : ReviewPalette.filterBackground,
                    in: Capsule()
                )
        }
        .buttonStyle(.plain)
    }

    private func count(for filter: ReviewFilter) -> Int {
        switch filter {
        case .all:
            return questions.count
        case .correct:
            return correctCount
        case .incorrect:
            return questions.count - correctCount
        }
    }

    private func questionCard(_ question: ReviewQuestion) -> some View {
        VStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 14) {
                HStack(spacing: 7) {
                    Text(RevisionRespuestasStrings.Review.questionNumber(question.id))
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(ReviewPalette.primaryText)

                    Text(question.category)
                        .font(.system(size: 10, weight: .semibold))
                        .foregroundColor(ReviewPalette.secondaryText)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(ReviewPalette.metadataBackground, in: Capsule())

                    Spacer(minLength: 0)

                    correctnessBadge(for: question)
                }

                questionPrompt(question)
                    .font(.system(size: 16))
                    .foregroundColor(ReviewPalette.primaryText)
                    .fixedSize(horizontal: false, vertical: true)

                answerBlock(
                    title: RevisionRespuestasStrings.Review.yourAnswer,
                    text: question.answer,
                    isCorrect: question.isCorrect
                )

                if let correctAnswer = question.correctAnswer {
                    answerBlock(
                        title: RevisionRespuestasStrings.Review.correctAnswer,
                        text: correctAnswer,
                        isCorrect: true
                    )
                }
            }
            .padding(16)

            explanationBlock(question.explanation)
        }
        .clipShape(RoundedRectangle(cornerRadius: 15))
        .background(.white, in: RoundedRectangle(cornerRadius: 15))
    }

    private func correctnessBadge(for question: ReviewQuestion) -> some View {
        HStack(spacing: 5) {
            Image(systemName: question.isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                .font(.system(size: 12))
            Text(
                question.isCorrect
                    ? RevisionRespuestasStrings.Review.correct
                    : RevisionRespuestasStrings.Review.incorrect
            )
            .font(.system(size: 10, weight: .semibold))
        }
        .foregroundColor(question.isCorrect ? ReviewPalette.success : ReviewPalette.failure)
        .padding(.horizontal, 9)
        .padding(.vertical, 5)
        .background(
            question.isCorrect
                ? ReviewPalette.successBackground
                : ReviewPalette.failureBackground,
            in: Capsule()
        )
    }

    private func questionPrompt(_ question: ReviewQuestion) -> Text {
        guard let highlight = question.promptHighlight else {
            return Text(question.promptPrefix)
        }

        return Text(question.promptPrefix)
            + Text(highlight)
                .foregroundColor(ReviewPalette.blue)
                .bold()
            + Text(question.promptSuffix)
    }

    private func answerBlock(
        title: String,
        text: String,
        isCorrect: Bool
    ) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(title)
                .font(.system(size: 11, weight: .medium))
                .foregroundColor(ReviewPalette.primaryText)

            HStack(alignment: .top, spacing: 9) {
                Image(systemName: isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                    .font(.system(size: 15))
                    .padding(.top, 2)

                Text(text)
                    .font(.system(size: 14))
                    .fixedSize(horizontal: false, vertical: true)
            }
            .foregroundColor(isCorrect ? ReviewPalette.successText : ReviewPalette.failureText)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(12)
            .background(
                isCorrect ? ReviewPalette.successBackground : ReviewPalette.failureBackground,
                in: RoundedRectangle(cornerRadius: 12)
            )
        }
    }

    private func explanationBlock(_ text: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 7) {
                Image(systemName: "lightbulb.fill")
                    .font(.system(size: 14))
                    .foregroundColor(ReviewPalette.blue)
                Text(RevisionRespuestasStrings.Review.explanation)
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(ReviewPalette.blue)
            }

            Text(text)
                .font(.system(size: 13))
                .foregroundColor(ReviewPalette.secondaryText)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(ReviewPalette.explanationBackground)
    }
}

private enum ReviewFilter: String, CaseIterable, Identifiable {
    case all
    case correct
    case incorrect

    var id: Self { self }

    func title(count: Int) -> String {
        switch self {
        case .all:
            return RevisionRespuestasStrings.Review.Filters.all(count)
        case .correct:
            return RevisionRespuestasStrings.Review.Filters.correct(count)
        case .incorrect:
            return RevisionRespuestasStrings.Review.Filters.incorrect(count)
        }
    }
}

private struct ReviewQuestion: Identifiable {
    let id: Int
    let category: String
    let promptPrefix: String
    let promptHighlight: String?
    let promptSuffix: String
    let answer: String
    let correctAnswer: String?
    let explanation: String
    let isCorrect: Bool
}

private enum ReviewPalette {
    static let canvas = Color(red: 0.965, green: 0.973, blue: 0.992)
    static let blue = Color(red: 0.02, green: 0.34, blue: 0.71)
    static let actionBlue = Color(red: 0.01, green: 0.36, blue: 0.76)
    static let primaryText = Color(red: 0.08, green: 0.14, blue: 0.22)
    static let secondaryText = Color(red: 0.30, green: 0.34, blue: 0.41)
    static let ringTrack = Color(red: 0.84, green: 0.91, blue: 0.97)
    static let tagBackground = Color(red: 0.91, green: 0.94, blue: 0.99)
    static let tagText = Color(red: 0.18, green: 0.34, blue: 0.57)
    static let metadataBackground = Color(red: 0.93, green: 0.95, blue: 0.98)
    static let filterBackground = Color(red: 0.95, green: 0.96, blue: 0.98)
    static let explanationBackground = Color(red: 0.93, green: 0.95, blue: 0.99)
    static let success = Color(red: 0.04, green: 0.48, blue: 0.35)
    static let successText = Color(red: 0.02, green: 0.38, blue: 0.27)
    static let successBackground = Color(red: 0.77, green: 0.97, blue: 0.88)
    static let failure = Color(red: 0.72, green: 0.12, blue: 0.17)
    static let failureText = Color(red: 0.58, green: 0.10, blue: 0.14)
    static let failureBackground = Color(red: 1.0, green: 0.91, blue: 0.91)
}
