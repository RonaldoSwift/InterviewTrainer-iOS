import Resumen
import SwiftUI

public struct HistorialView: View {
    @Environment(\.dismiss) private var dismiss

    private let sessions = [
        HistorySession(
            id: "schemas-targets",
            title: HistorialStrings.Historial.Sessions.schemasTitle,
            date: HistorialStrings.Historial.Sessions.today,
            level: HistorialStrings.Historial.Level.intermediate,
            language: HistorialStrings.Historial.Language.spanish,
            score: 80,
            correctCount: 4,
            incorrectCount: 1,
            symbol: "chevron.left.forwardslash.chevron.right",
            tint: HistoryPalette.blue,
            isSuccessful: true
        ),
        HistorySession(
            id: "memory-arc",
            title: HistorialStrings.Historial.Sessions.memoryTitle,
            date: HistorialStrings.Historial.Sessions.yesterday,
            level: HistorialStrings.Historial.Level.advanced,
            language: HistorialStrings.Historial.Language.spanish,
            score: 100,
            correctCount: 5,
            incorrectCount: 0,
            symbol: "gearshape.fill",
            tint: HistoryPalette.success,
            isSuccessful: true
        ),
        HistorySession(
            id: "combine-framework",
            title: HistorialStrings.Historial.Sessions.combineTitle,
            date: HistorialStrings.Historial.Sessions.pastDate,
            level: HistorialStrings.Historial.Level.beginner,
            language: HistorialStrings.Historial.Language.english,
            score: 60,
            correctCount: 3,
            incorrectCount: 2,
            symbol: "arrow.left.arrow.right",
            tint: HistoryPalette.failure,
            isSuccessful: false
        ),
    ]

    public init() {}

    public var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 16) {
                navigationHeader
                historyHeading
                averageCard

                ForEach(sessions) { session in
                    sessionCard(session)
                }

                nextChallengeCard
            }
            .padding(.horizontal, 16)
            .padding(.top, 8)
            .padding(.bottom, 24)
        }
        .background(HistoryPalette.canvas.ignoresSafeArea())
        .navigationBarHidden(true)
    }

    private var navigationHeader: some View {
        HStack {
            Button {
                dismiss()
            } label: {
                Image(systemName: "chevron.left")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(HistoryPalette.blue)
                    .frame(width: 32, height: 36, alignment: .leading)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel(HistorialStrings.Historial.back)

            Spacer()

            Text(HistorialStrings.Historial.title)
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(HistoryPalette.primaryText)

            Spacer()

            Color.clear
                .frame(width: 32, height: 36)
        }
    }

    private var historyHeading: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .center, spacing: 8) {
                Text(HistorialStrings.Historial.completedExams)
                    .font(.system(size: 19, weight: .bold))
                    .foregroundColor(HistoryPalette.primaryText)
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)

                Text(HistorialStrings.Historial.sessionCount(sessions.count))
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundColor(HistoryPalette.blue)
                    .padding(.horizontal, 9)
                    .padding(.vertical, 4)
                    .background(HistoryPalette.tagBackground, in: Capsule())
            }

            Text(HistorialStrings.Historial.subtitle)
                .font(.system(size: 14))
                .foregroundColor(HistoryPalette.secondaryText)
        }
    }

    private var averageCard: some View {
        HStack(spacing: 14) {
            Image(systemName: "chart.line.uptrend.xyaxis")
                .font(.system(size: 21, weight: .bold))
                .foregroundColor(.white)
                .frame(width: 48, height: 48)
                .background(HistoryPalette.mint, in: Circle())

            VStack(alignment: .leading, spacing: 2) {
                Text(HistorialStrings.Historial.averageRate)
                    .font(.system(size: 10, weight: .bold))
                    .tracking(0.6)
                    .foregroundColor(HistoryPalette.secondaryText)

                HStack(alignment: .firstTextBaseline, spacing: 7) {
                    Text("80%")
                        .font(.system(size: 25, weight: .bold))
                        .foregroundColor(HistoryPalette.primaryText)

                    Text(HistorialStrings.Historial.correctThisWeek)
                        .font(.system(size: 13))
                        .foregroundColor(HistoryPalette.secondaryText)
                        .lineLimit(1)
                        .truncationMode(.tail)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(.white, in: RoundedRectangle(cornerRadius: 15))
    }

    private var nextChallengeCard: some View {
        VStack(spacing: 12) {
            Image(systemName: "graduationcap.fill")
                .font(.system(size: 25, weight: .medium))
                .foregroundColor(HistoryPalette.blue)
                .frame(width: 56, height: 56)
                .background(HistoryPalette.ringTrack, in: Circle())

            Text(HistorialStrings.Historial.nextChallengeTitle)
                .font(.system(size: 17, weight: .bold))
                .foregroundColor(HistoryPalette.primaryText)
                .multilineTextAlignment(.center)

            Text(HistorialStrings.Historial.nextChallengeDescription)
                .font(.system(size: 13))
                .foregroundColor(HistoryPalette.secondaryText)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)

            Button(action: {}) {
                HStack(spacing: 9) {
                    Image(systemName: "play.fill")
                        .font(.system(size: 13, weight: .semibold))
                    Text(HistorialStrings.Historial.startNewExam)
                        .font(.system(size: 14, weight: .bold))
                }
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 48)
                .background(HistoryPalette.actionBlue, in: RoundedRectangle(cornerRadius: 12))
            }
            .buttonStyle(.plain)
            .padding(.top, 2)
        }
        .frame(maxWidth: .infinity)
        .padding(16)
        .background(.white, in: RoundedRectangle(cornerRadius: 15))
    }

    private func sessionCard(_ session: HistorySession) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 6) {
                HStack(spacing: 6) {
                    Image(systemName: session.symbol)
                        .font(.system(size: 11, weight: .semibold))
                    Text(session.title)
                        .font(.system(size: 12, weight: .semibold))
                        .lineLimit(1)
                }
                .foregroundColor(HistoryPalette.blue)
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(HistoryPalette.tagBackground, in: Capsule())

                Spacer(minLength: 0)

                Text(session.date)
                    .font(.system(size: 10))
                    .foregroundColor(HistoryPalette.primaryText)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }

            HStack(spacing: 7) {
                metadataTag(
                    symbol: "bolt.fill",
                    title: session.level
                )
                metadataTag(
                    symbol: "globe",
                    title: session.language
                )
            }

            HStack(spacing: 9) {
                scoreRing(for: session)

                VStack(alignment: .leading, spacing: 4) {
                    Text("\(session.score)%")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(HistoryPalette.primaryText)

                    Text(
                        HistorialStrings.Historial.answerCounts(
                            session.correctCount,
                            session.incorrectCount
                        )
                    )
                    .font(.system(size: 10, weight: .medium))
                    .foregroundColor(
                        session.isSuccessful ? HistoryPalette.levelText : HistoryPalette.failureText
                    )
                    .lineLimit(1)
                    .minimumScaleFactor(0.75)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 5)
                    .background(
                        session.isSuccessful
                            ? HistoryPalette.successBackground
                            : HistoryPalette.failureBackground,
                        in: Capsule()
                    )
                }

                Spacer(minLength: 0)

                NavigationLink(destination: ResumenView()) {
                    HStack(spacing: 7) {
                        Text(HistorialStrings.Historial.viewSummary)
                            .font(.system(size: 14, weight: .bold))
                            .multilineTextAlignment(.trailing)
                        Image(systemName: "chevron.right")
                            .font(.system(size: 11, weight: .semibold))
                    }
                    .foregroundColor(HistoryPalette.blue)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(15)
        .background(.white, in: RoundedRectangle(cornerRadius: 15))
    }

    private func scoreRing(for session: HistorySession) -> some View {
        ZStack {
            Circle()
                .stroke(HistoryPalette.ringTrack, lineWidth: 4)

            Circle()
                .trim(from: 0, to: Double(session.score) / 100)
                .stroke(
                    session.tint,
                    style: StrokeStyle(lineWidth: 4, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))

            Text("\(session.score)%")
                .font(.system(size: 10, weight: .bold))
                .foregroundColor(HistoryPalette.primaryText)
        }
        .frame(width: 48, height: 48)
        .accessibilityLabel(HistorialStrings.Historial.sessionScore(session.score))
    }

    private func metadataTag(symbol: String, title: String) -> some View {
        HStack(spacing: 4) {
            Image(systemName: symbol)
                .font(.system(size: 9))
            Text(title)
                .font(.system(size: 10))
        }
        .foregroundColor(HistoryPalette.secondaryText)
        .padding(.horizontal, 7)
        .padding(.vertical, 4)
        .background(HistoryPalette.metadataBackground, in: Capsule())
    }
}

private struct HistorySession: Identifiable {
    let id: String
    let title: String
    let date: String
    let level: String
    let language: String
    let score: Int
    let correctCount: Int
    let incorrectCount: Int
    let symbol: String
    let tint: Color
    let isSuccessful: Bool
}

private enum HistoryPalette {
    static let canvas = Color(red: 0.965, green: 0.973, blue: 0.992)
    static let blue = Color(red: 0.02, green: 0.34, blue: 0.71)
    static let actionBlue = Color(red: 0.01, green: 0.43, blue: 0.91)
    static let primaryText = Color(red: 0.08, green: 0.14, blue: 0.22)
    static let secondaryText = Color(red: 0.30, green: 0.34, blue: 0.41)
    static let mint = Color(red: 0.35, green: 0.91, blue: 0.72)
    static let ringTrack = Color(red: 0.85, green: 0.90, blue: 0.98)
    static let tagBackground = Color(red: 0.89, green: 0.93, blue: 0.99)
    static let metadataBackground = Color(red: 0.90, green: 0.93, blue: 0.98)
    static let successBackground = Color(red: 0.70, green: 0.96, blue: 0.86)
    static let levelText = Color(red: 0.08, green: 0.40, blue: 0.29)
    static let success = Color(red: 0.03, green: 0.48, blue: 0.34)
    static let failureBackground = Color(red: 1.0, green: 0.86, blue: 0.86)
    static let failure = Color(red: 0.80, green: 0.14, blue: 0.20)
    static let failureText = Color(red: 0.68, green: 0.12, blue: 0.17)
}
