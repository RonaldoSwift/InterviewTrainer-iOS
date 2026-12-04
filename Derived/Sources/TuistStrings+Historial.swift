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
public enum HistorialStrings: Sendable {

  public enum Historial: Sendable {
    /// ✓ %d correct • %d incorrect
    public static func answerCounts(_ p1: Int, _ p2: Int) -> String {
      return HistorialStrings.tr("Localizable", "historial.answerCounts",p1, p2)
    }
    /// AVERAGE ACCURACY RATE
    public static let averageRate = HistorialStrings.tr("Localizable", "historial.averageRate")
    /// Back
    public static let back = HistorialStrings.tr("Localizable", "historial.back")
    /// Completed exams
    public static let completedExams = HistorialStrings.tr("Localizable", "historial.completedExams")
    /// of answers correct this week
    public static let correctThisWeek = HistorialStrings.tr("Localizable", "historial.correctThisWeek")
    /// Practicing 10 minutes a day improves your technical retention by 40%.
    public static let nextChallengeDescription = HistorialStrings.tr("Localizable", "historial.nextChallengeDescription")
    /// Ready for the next challenge?
    public static let nextChallengeTitle = HistorialStrings.tr("Localizable", "historial.nextChallengeTitle")
    /// %d completed
    public static func sessionCount(_ p1: Int) -> String {
      return HistorialStrings.tr("Localizable", "historial.sessionCount",p1)
    }
    /// Score: %d percent
    public static func sessionScore(_ p1: Int) -> String {
      return HistorialStrings.tr("Localizable", "historial.sessionScore",p1)
    }
    /// Start a new exam
    public static let startNewExam = HistorialStrings.tr("Localizable", "historial.startNewExam")
    /// Your recent progress in technical sessions
    public static let subtitle = HistorialStrings.tr("Localizable", "historial.subtitle")
    /// History
    public static let title = HistorialStrings.tr("Localizable", "historial.title")
    /// View summary
    public static let viewSummary = HistorialStrings.tr("Localizable", "historial.viewSummary")

    public enum Language: Sendable {
      /// English
      public static let english = HistorialStrings.tr("Localizable", "historial.language.english")
      /// Spanish
      public static let spanish = HistorialStrings.tr("Localizable", "historial.language.spanish")
    }

    public enum Level: Sendable {
      /// Advanced
      public static let advanced = HistorialStrings.tr("Localizable", "historial.level.advanced")
      /// Beginner
      public static let beginner = HistorialStrings.tr("Localizable", "historial.level.beginner")
      /// Intermediate
      public static let intermediate = HistorialStrings.tr("Localizable", "historial.level.intermediate")
    }

    public enum Sessions: Sendable {
      /// Combine Framework
      public static let combineTitle = HistorialStrings.tr("Localizable", "historial.sessions.combineTitle")
      /// Memory & ARC
      public static let memoryTitle = HistorialStrings.tr("Localizable", "historial.sessions.memoryTitle")
      /// 20 Oct 2024
      public static let pastDate = HistorialStrings.tr("Localizable", "historial.sessions.pastDate")
      /// Schemas & Targets
      public static let schemasTitle = HistorialStrings.tr("Localizable", "historial.sessions.schemasTitle")
      /// Today, 14:30
      public static let today = HistorialStrings.tr("Localizable", "historial.sessions.today")
      /// Yesterday, 18:15
      public static let yesterday = HistorialStrings.tr("Localizable", "historial.sessions.yesterday")
    }
  }
}
// swiftlint:enable explicit_type_interface function_parameter_count identifier_name line_length
// swiftlint:enable nesting type_body_length type_name

// MARK: - Implementation Details

extension HistorialStrings {
  private static func tr(_ table: String, _ key: String, _ args: CVarArg...) -> String {
    let format = Bundle.module.localizedString(forKey: key, value: nil, table: table)
    return String(format: format, locale: Locale.current, arguments: args)
  }
}

// swiftlint:disable convenience_type
// swiftformat:enable all
// swiftlint:enable all
