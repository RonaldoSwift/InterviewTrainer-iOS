import Ajustes
import SwiftUI

public struct ExamView: View {
    @StateObject private var viewModel: ExamViewModel

    public init(exam: Exam?, onSubmitExam: @escaping ExamViewModel.SubmitExamAction) {
        _viewModel = StateObject(
            wrappedValue: ExamViewModel(exam: exam, onSubmitExam: onSubmitExam)
        )
    }

    public var body: some View {
        Group {
            if let exam = viewModel.exam, let question = viewModel.currentQuestion {
                VStack(spacing: 0) {
                    progressHeader(for: exam)
                        .padding(.top, 8)

                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 14) {
                            questionCard(question.statement, topic: exam.topic)

                            VStack(spacing: 12) {
                                ForEach(Array(question.options.enumerated()), id: \.element.id) { index, option in
                                    optionButton(
                                        option,
                                        label: optionLabel(for: index),
                                        questionID: question.id
                                    )
                                }
                            }
                        }
                        .padding(.top, 16)
                        .padding(.bottom, 12)
                    }

                    navigationControls(for: exam)
                }
                .padding(.horizontal, 16)
                .background(ExamPalette.canvas.ignoresSafeArea())
            } else {
                ProgressView()
            }
        }
        .navigationTitle(ExamStrings.Exam.inProgressTitle)
        .navigationBarTitleDisplayMode(.inline)
    }

    private func progressHeader(for exam: Exam) -> some View {
        VStack(spacing: 10) {
            HStack(spacing: 10) {
                Text(
                    ExamStrings.Exam.questionProgress(
                        viewModel.currentQuestionIndex + 1,
                        exam.questions.count
                    )
                )
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(ExamPalette.primaryText)

                Text(ExamStrings.Exam.progressPercentage(progressPercentage(for: exam)))
                .font(.system(size: 11, weight: .semibold))
                .foregroundStyle(ExamPalette.blue)
                .padding(.horizontal, 9)
                .padding(.vertical, 4)
                .background(ExamPalette.chip, in: Capsule())

                Spacer(minLength: 0)
            }

            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(ExamPalette.progressTrack)
                    Capsule()
                        .fill(ExamPalette.blue)
                        .frame(
                            width: geometry.size.width
                                * CGFloat(progressPercentage(for: exam)) / 100
                        )
                }
            }
            .frame(height: 8)
        }
    }

    private func questionCard(_ statement: String, topic: String) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                HStack(spacing: 6) {
                    Image(systemName: "chevron.left.forwardslash.chevron.right")
                        .font(.system(size: 11, weight: .bold))
                    Text(ExamStrings.Exam.topicBadge(topic))
                    .font(.system(size: 11, weight: .semibold))
                }
                .foregroundStyle(ExamPalette.blue)
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .background(ExamPalette.chip, in: Capsule())

                Spacer()

                Image(systemName: "bookmark")
                    .font(.system(size: 17, weight: .medium))
                    .foregroundStyle(ExamPalette.primaryText)
                    .accessibilityHidden(true)
            }

            Text(statement)
                .font(.system(size: 20, weight: .bold))
                .foregroundStyle(ExamPalette.primaryText)
                .lineSpacing(2)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.white, in: RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.035), radius: 3, x: 0, y: 1)
    }

    private func optionButton(
        _ option: AnswerOption,
        label: String,
        questionID: String
    ) -> some View {
        let isSelected = viewModel.selectedOptionID(for: questionID) == option.id

        return Button {
            viewModel.selectOption(option.id)
        } label: {
            HStack(spacing: 12) {
                Text(label)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(isSelected ? .white : ExamPalette.primaryText)
                    .frame(width: 32, height: 32)
                    .background(
                        isSelected ? ExamPalette.blue : ExamPalette.chip,
                        in: RoundedRectangle(cornerRadius: 8)
                    )

                Text(option.text)
                    .font(.system(size: 16))
                    .foregroundStyle(ExamPalette.primaryText)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: .infinity, alignment: .leading)

                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .font(.system(size: 19, weight: .medium))
                    .foregroundStyle(
                        isSelected ? ExamPalette.blue : ExamPalette.unselectedControl
                    )
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                isSelected ? ExamPalette.selectedCard : .white,
                in: RoundedRectangle(cornerRadius: 14)
            )
            .shadow(color: .black.opacity(0.035), radius: 3, x: 0, y: 1)
        }
        .buttonStyle(.plain)
        .disabled(viewModel.isLoading)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    private func navigationControls(for exam: Exam) -> some View {
        VStack(spacing: 10) {
            HStack(spacing: 12) {
                Button {
                    viewModel.previousQuestion()
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "arrow.left")
                        Text(ExamStrings.Exam.previous)
                    }
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(
                        isPreviousDisabled ? ExamPalette.disabledText : ExamPalette.secondaryText
                    )
                    .frame(maxWidth: .infinity)
                    .frame(height: 48)
                    .background(
                        isPreviousDisabled ? ExamPalette.disabledButton : ExamPalette.chip,
                        in: RoundedRectangle(cornerRadius: 12)
                    )
                }
                .buttonStyle(.plain)
                .disabled(isPreviousDisabled)

                Button {
                    if viewModel.isLastQuestion {
                        Task {
                            await viewModel.submitExam()
                        }
                    } else {
                        viewModel.nextQuestion()
                    }
                } label: {
                    HStack(spacing: 8) {
                        if viewModel.isLoading {
                            ProgressView()
                                .tint(.white)
                            Text(ExamStrings.Exam.sending)
                        } else if viewModel.isLastQuestion {
                            Text(ExamStrings.Exam.finish)
                        } else {
                            Image(systemName: "play.fill")
                                .font(.system(size: 12, weight: .bold))
                            Text(ExamStrings.Exam.sendAnswer)
                        }
                    }
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 48)
                    .background(ExamPalette.blue, in: RoundedRectangle(cornerRadius: 12))
                    .shadow(color: ExamPalette.blue.opacity(0.18), radius: 4, x: 0, y: 2)
                }
                .buttonStyle(.plain)
                .disabled(
                    viewModel.isLoading || (viewModel.isLastQuestion && !viewModel.canSubmit)
                )
            }

            if !viewModel.isLastQuestion {
                Text(ExamStrings.Exam.finishHint(exam.questions.count))
                .font(.system(size: 11, weight: .medium))
                .foregroundStyle(ExamPalette.secondaryText)
                .multilineTextAlignment(.center)
            }
        }
        .padding(.top, 4)
        .padding(.bottom, 4)
    }

    private var isPreviousDisabled: Bool {
        viewModel.currentQuestionIndex == 0 || viewModel.isLoading
    }

    private func progressPercentage(for exam: Exam) -> Int {
        guard !exam.questions.isEmpty else {
            return 0
        }

        return Int(
            (Double(viewModel.currentQuestionIndex + 1) / Double(exam.questions.count) * 100).rounded()
        )
    }

    private func optionLabel(for index: Int) -> String {
        let labels = ["A", "B", "C", "D"]
        return labels.indices.contains(index) ? labels[index] : "\(index + 1)"
    }

}

private enum ExamPalette {
    static let canvas = Color(red: 0.965, green: 0.973, blue: 0.992)
    static let chip = Color(red: 0.92, green: 0.95, blue: 0.99)
    static let selectedCard = Color(red: 0.93, green: 0.955, blue: 1.0)
    static let progressTrack = Color(red: 0.86, green: 0.90, blue: 0.98)
    static let blue = Color(red: 0.02, green: 0.34, blue: 0.71)
    static let primaryText = Color(red: 0.08, green: 0.14, blue: 0.22)
    static let secondaryText = Color(red: 0.25, green: 0.29, blue: 0.36)
    static let unselectedControl = Color(red: 0.74, green: 0.77, blue: 0.83)
    static let disabledButton = Color(red: 0.92, green: 0.945, blue: 0.98)
    static let disabledText = Color(red: 0.67, green: 0.70, blue: 0.77)
}
