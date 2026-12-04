import RevisionRespuestas
import SwiftUI

public struct ResumenView: View {
    @Environment(\.dismiss) private var dismiss

    private let questions = [
        QuestionRow(
            statement: ResumenStrings.Resumen.Questions.valueTypes,
            status: ResumenStrings.Resumen.Questions.correct,
            detail: ResumenStrings.Resumen.Questions.valueTypesDetail,
            isCorrect: true
        ),
        QuestionRow(
            statement: ResumenStrings.Resumen.Questions.arcReferences,
            status: ResumenStrings.Resumen.Questions.correct,
            detail: ResumenStrings.Resumen.Questions.arcReferencesDetail,
            isCorrect: true
        ),
        QuestionRow(
            statement: ResumenStrings.Resumen.Questions.actorKeyword,
            status: ResumenStrings.Resumen.Questions.incorrect,
            detail: ResumenStrings.Resumen.Questions.actorKeywordDetail,
            isCorrect: false
        ),
        QuestionRow(
            statement: ResumenStrings.Resumen.Questions.taskGroup,
            status: ResumenStrings.Resumen.Questions.correct,
            detail: ResumenStrings.Resumen.Questions.taskGroupDetail,
            isCorrect: true
        ),
        QuestionRow(
            statement: ResumenStrings.Resumen.Questions.unownedReference,
            status: ResumenStrings.Resumen.Questions.correct,
            detail: ResumenStrings.Resumen.Questions.unownedReferenceDetail,
            isCorrect: true
        ),
    ]

    public init() {}

    public var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 16) {
                navigationHeader
                examInformation
                evaluationCard
                metrics
                questionList
                actions
            }
            .padding(.horizontal, 16)
            .padding(.top, 8)
            .padding(.bottom, 24)
        }
        .background(ResumenPalette.canvas.ignoresSafeArea())
        .navigationBarHidden(true)
    }

    private var navigationHeader: some View {
        HStack {
            Button {
                dismiss()
            } label: {
                Image(systemName: "chevron.left")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(ResumenPalette.blue)
                    .frame(width: 32, height: 36, alignment: .leading)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel(ResumenStrings.Resumen.back)

            Spacer()

            Text(ResumenStrings.Resumen.title)
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(ResumenPalette.primaryText)

            Spacer()

            Color.clear
                .frame(width: 32, height: 36)
        }
    }

    private var examInformation: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 6) {
                tag(ResumenStrings.Resumen.category)
                tag(ResumenStrings.Resumen.level)
            }

            Text(ResumenStrings.Resumen.examTitle)
                .font(.system(size: 23, weight: .bold))
                .foregroundColor(ResumenPalette.primaryText)
                .fixedSize(horizontal: false, vertical: true)

            HStack(spacing: 7) {
                Image(systemName: "clock")
                Text(ResumenStrings.Resumen.completedAt)
                Image(systemName: "globe")
                    .padding(.leading, 2)
                Text(ResumenStrings.Resumen.language)
            }
            .font(.system(size: 13))
            .foregroundColor(ResumenPalette.secondaryText)
        }
    }

    private var evaluationCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(alignment: .center, spacing: 12) {
                VStack(alignment: .leading, spacing: 5) {
                    Text(ResumenStrings.Resumen.approval)
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundColor(ResumenPalette.levelText)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 4)
                        .background(ResumenPalette.levelBackground, in: Capsule())

                    Text("80%")
                        .font(.system(size: 32, weight: .bold))
                        .foregroundColor(ResumenPalette.primaryText)

                    Text(ResumenStrings.Resumen.correctCount(4, 5))
                        .font(.system(size: 14))
                        .foregroundColor(ResumenPalette.secondaryText)
                }

                Spacer(minLength: 0)

                ZStack {
                    Circle()
                        .stroke(ResumenPalette.ringTrack, lineWidth: 6)

                    Circle()
                        .trim(from: 0, to: 0.8)
                        .stroke(
                            ResumenPalette.blue,
                            style: StrokeStyle(lineWidth: 6, lineCap: .round)
                        )
                        .rotationEffect(.degrees(-90))

                    Image(systemName: "graduationcap.fill")
                        .font(.system(size: 23, weight: .medium))
                        .foregroundColor(ResumenPalette.blue)
                }
                .frame(width: 76, height: 76)
                .padding(.trailing, 2)
                .accessibilityLabel(ResumenStrings.Resumen.approval)
            }

            VStack(spacing: 7) {
                HStack {
                    Text(ResumenStrings.Resumen.evaluationProgress)
                    Spacer()
                    Text(ResumenStrings.Resumen.points)
                        .fontWeight(.semibold)
                        .foregroundColor(ResumenPalette.blue)
                }
                .font(.system(size: 11))
                .foregroundColor(ResumenPalette.secondaryText)

                GeometryReader { geometry in
                    ZStack(alignment: .leading) {
                        Capsule()
                            .fill(ResumenPalette.ringTrack)
                        Capsule()
                            .fill(ResumenPalette.blue)
                            .frame(width: geometry.size.width * 0.8)
                    }
                }
                .frame(height: 8)
            }
        }
        .padding(16)
        .background(.white, in: RoundedRectangle(cornerRadius: 16))
    }

    private var metrics: some View {
        HStack(spacing: 10) {
            metric(
                count: "4",
                title: ResumenStrings.Resumen.correctAnswers,
                symbol: "checkmark",
                color: ResumenPalette.success,
                background: ResumenPalette.successBackground
            )
            metric(
                count: "1",
                title: ResumenStrings.Resumen.incorrectAnswers,
                symbol: "xmark",
                color: ResumenPalette.failure,
                background: ResumenPalette.failureBackground
            )
            metric(
                count: "5",
                title: ResumenStrings.Resumen.total,
                symbol: "list.bullet",
                color: ResumenPalette.blue,
                background: ResumenPalette.ringTrack
            )
        }
    }

    private var questionList: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .firstTextBaseline) {
                Text(ResumenStrings.Resumen.questionDetails)
                    .font(.system(size: 17, weight: .bold))
                    .foregroundColor(ResumenPalette.primaryText)
                Spacer()
                Text(ResumenStrings.Resumen.itemCount(questions.count))
                    .font(.system(size: 11))
                    .foregroundColor(ResumenPalette.secondaryText)
            }

            VStack(spacing: 0) {
                ForEach(Array(questions.enumerated()), id: \.offset) { index, question in
                    questionRow(question)

                    if index < questions.count - 1 {
                        Divider()
                            .overlay(ResumenPalette.divider)
                            .padding(.leading, 50)
                    }
                }
            }
            .background(.white, in: RoundedRectangle(cornerRadius: 14))
        }
    }

    private var actions: some View {
        VStack(spacing: 10) {
            NavigationLink(destination: RevisionRespuestasView()) {
                actionButtonLabel(
                    title: ResumenStrings.Resumen.reviewAnswers,
                    symbol: "arrow.right",
                    isPrimary: true
                )
            }
            .buttonStyle(.plain)
            actionButton(
                title: ResumenStrings.Resumen.repeatPractice,
                symbol: "arrow.counterclockwise",
                isPrimary: false
            )
        }
        .padding(.top, 2)
    }

    private func tag(_ title: String) -> some View {
        Text(title)
            .font(.system(size: 11, weight: .semibold))
            .foregroundColor(ResumenPalette.tagText)
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(ResumenPalette.tagBackground, in: Capsule())
    }

    private func metric(
        count: String,
        title: String,
        symbol: String,
        color: Color,
        background: Color
    ) -> some View {
        VStack(spacing: 3) {
            Image(systemName: symbol)
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(color)
                .frame(width: 32, height: 32)
                .background(background, in: Circle())

            Text(count)
                .font(.system(size: 17, weight: .bold))
                .foregroundColor(ResumenPalette.primaryText)

            Text(title)
                .font(.system(size: 10))
                .foregroundColor(ResumenPalette.primaryText)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
        }
        .frame(maxWidth: .infinity, minHeight: 90)
        .padding(.vertical, 7)
        .background(.white, in: RoundedRectangle(cornerRadius: 14))
    }

    private func questionRow(_ question: QuestionRow) -> some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: question.isCorrect ? "checkmark" : "xmark")
                .font(.system(size: 12, weight: .bold))
                .foregroundColor(
                    question.isCorrect ? ResumenPalette.success : ResumenPalette.failure
                )
                .frame(width: 24, height: 24)
                .background(
                    question.isCorrect
                        ? ResumenPalette.successBackground
                        : ResumenPalette.failureBackground,
                    in: Circle()
                )

            VStack(alignment: .leading, spacing: 5) {
                Text(question.statement)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(ResumenPalette.primaryText)
                    .fixedSize(horizontal: false, vertical: true)

                HStack(alignment: .top, spacing: 6) {
                    Text(question.status)
                        .fontWeight(.semibold)
                        .foregroundColor(
                            question.isCorrect ? ResumenPalette.success : ResumenPalette.failure
                        )
                    Text("·")
                        .foregroundColor(ResumenPalette.secondaryText)
                    Text(question.detail)
                        .foregroundColor(ResumenPalette.secondaryText)
                }
                .font(.system(size: 11))
                .fixedSize(horizontal: false, vertical: true)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
    }

    private func actionButton(
        title: String,
        symbol: String,
        isPrimary: Bool
    ) -> some View {
        Button(action: {}) {
            actionButtonLabel(title: title, symbol: symbol, isPrimary: isPrimary)
        }
        .buttonStyle(.plain)
    }

    private func actionButtonLabel(
        title: String,
        symbol: String,
        isPrimary: Bool
    ) -> some View {
        HStack(spacing: 9) {
            if !isPrimary {
                Image(systemName: symbol)
                    .font(.system(size: 14, weight: .semibold))
            }
            Text(title)
                .font(.system(size: 14, weight: .bold))
            if isPrimary {
                Image(systemName: symbol)
                    .font(.system(size: 14, weight: .semibold))
            }
        }
        .foregroundColor(isPrimary ? .white : ResumenPalette.blue)
        .frame(maxWidth: .infinity)
        .frame(height: 48)
        .background(
            isPrimary ? ResumenPalette.actionBlue : ResumenPalette.secondaryButton,
            in: RoundedRectangle(cornerRadius: 12)
        )
    }
}

private struct QuestionRow {
    let statement: String
    let status: String
    let detail: String
    let isCorrect: Bool
}

private enum ResumenPalette {
    static let canvas = Color(red: 0.965, green: 0.973, blue: 0.992)
    static let blue = Color(red: 0.02, green: 0.34, blue: 0.71)
    static let actionBlue = Color(red: 0.01, green: 0.43, blue: 0.91)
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
    static let tagBackground = Color(red: 0.88, green: 0.91, blue: 0.99)
    static let tagText = Color(red: 0.16, green: 0.31, blue: 0.56)
    static let divider = Color(red: 0.91, green: 0.93, blue: 0.96)
}
