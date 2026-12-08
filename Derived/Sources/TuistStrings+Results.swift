// swiftlint:disable:this file_name
// swiftlint:disable all
// swift-format-ignore-file
// swiftformat:disable all
// Generated using tuist — https://github.com/tuist/tuist

import Foundation

// swiftlint:disable superfluous_disable_command file_length implicit_return

// MARK: - Strings

// swiftlint:disable explicit_type_interface function_parameter_count identifier_name line_length
// swiftlint:disable nesting type_body_length type_name
public enum ResultsStrings: Sendable {

  public enum Results: Sendable {
    /// Correct answers
    public static let correctAnswers = ResultsStrings.tr("Localizable", "results.correctAnswers")
    /// History
    public static let history = ResultsStrings.tr("Localizable", "results.history")
    /// Back to home
    public static let home = ResultsStrings.tr("Localizable", "results.home")
    /// Incorrect answers
    public static let incorrectAnswers = ResultsStrings.tr("Localizable", "results.incorrectAnswers")
    /// The exam result could not be found.
    public static let missing = ResultsStrings.tr("Localizable", "results.missing")
    /// PERFORMANCE
    public static let performance = ResultsStrings.tr("Localizable", "results.performance")
    /// /100
    public static let scoreOutOfLabel = ResultsStrings.tr("Localizable", "results.scoreOutOfLabel")
    /// %d%%
    public static func scorePercentage(_ p1: Int) -> String {
      return ResultsStrings.tr("Localizable", "results.scorePercentage",p1)
    }
    /// Summary
    public static let summary = ResultsStrings.tr("Localizable", "results.summary")

    public enum Encouragement: Sendable {
      /// You're on the right track. Keep practicing for your interview.
      public static let progress = ResultsStrings.tr("Localizable", "results.encouragement.progress")
      /// Great job! You have a solid foundation for your interview.
      public static let solid = ResultsStrings.tr("Localizable", "results.encouragement.solid")
      /// Every practice brings you closer to your next interview.
      public static let starting = ResultsStrings.tr("Localizable", "results.encouragement.starting")
    }

    public enum History: Sendable {
      /// Close
      public static let close = ResultsStrings.tr("Localizable", "results.history.close")
      /// History will be available soon.
      public static let unavailableMessage = ResultsStrings.tr("Localizable", "results.history.unavailableMessage")
      /// History
      public static let unavailableTitle = ResultsStrings.tr("Localizable", "results.history.unavailableTitle")
    }

    public enum Level: Sendable {
      /// Good progress
      public static let progress = ResultsStrings.tr("Localizable", "results.level.progress")
      /// Strong level
      public static let solid = ResultsStrings.tr("Localizable", "results.level.solid")
      /// Keep practicing
      public static let starting = ResultsStrings.tr("Localizable", "results.level.starting")
    }

    public enum Summary: Sendable {
      /// Close
      public static let close = ResultsStrings.tr("Localizable", "results.summary.close")
      /// Correct
      public static let correct = ResultsStrings.tr("Localizable", "results.summary.correct")
      /// Correct answer: %@
      public static func correctAnswer(_ p1: Any) -> String {
        return ResultsStrings.tr("Localizable", "results.summary.correctAnswer",String(describing: p1))
      }
      /// Explanation: %@
      public static func explanation(_ p1: Any) -> String {
        return ResultsStrings.tr("Localizable", "results.summary.explanation",String(describing: p1))
      }
      /// Incorrect
      public static let incorrect = ResultsStrings.tr("Localizable", "results.summary.incorrect")
      /// %d. %@
      public static func question(_ p1: Int, _ p2: Any) -> String {
        return ResultsStrings.tr("Localizable", "results.summary.question",p1, String(describing: p2))
      }
      /// Summary
      public static let title = ResultsStrings.tr("Localizable", "results.summary.title")
      /// Your answer: %@
      public static func yourAnswer(_ p1: Any) -> String {
        return ResultsStrings.tr("Localizable", "results.summary.yourAnswer",String(describing: p1))
      }
    }
  }
}
// swiftlint:enable explicit_type_interface function_parameter_count identifier_name line_length
// swiftlint:enable nesting type_body_length type_name

// MARK: - Implementation Details

extension ResultsStrings {
  private static func tr(_ table: String, _ key: String, _ args: CVarArg...) -> String {
    let format = Bundle.module.localizedString(forKey: key, value: nil, table: table)
    return String(format: format, locale: Locale.current, arguments: args)
  }
}

// swiftlint:disable convenience_type
// swiftformat:enable all
// swiftlint:enable all
