import Ajustes
import Combine
import Foundation

@MainActor
public final class ResultsViewModel: ObservableObject {
    public let result: ExamResult?

    public var roundedScore: Int {
        Int((result?.score ?? 0).rounded())
    }

    public var scoreProgress: Double {
        min(max(result?.score ?? 0, 0), 100) / 100
    }

    public var correctAnswers: Int {
        result?.correctAnswers ?? 0
    }

    public var incorrectAnswers: Int {
        result?.incorrectAnswers ?? 0
    }

    public var scorePercentage: String {
        ResultsStrings.Results.scorePercentage(roundedScore)
    }

    public var levelTitle: String {
        guard let score = result?.score else {
            return ResultsStrings.Results.Level.starting
        }
        if score >= 80 {
            return ResultsStrings.Results.Level.solid
        }
        if score >= 60 {
            return ResultsStrings.Results.Level.progress
        }
        return ResultsStrings.Results.Level.starting
    }

    public var encouragement: String {
        guard let score = result?.score else {
            return ResultsStrings.Results.Encouragement.starting
        }
        if score >= 80 {
            return ResultsStrings.Results.Encouragement.solid
        }
        if score >= 60 {
            return ResultsStrings.Results.Encouragement.progress
        }
        return ResultsStrings.Results.Encouragement.starting
    }

    public init(result: ExamResult?) {
        self.result = result
    }
}
