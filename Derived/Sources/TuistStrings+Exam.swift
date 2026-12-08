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
public enum ExamStrings: Sendable {

  public enum Exam: Sendable {
    /// Finish exam
    public static let finish = ExamStrings.tr("Localizable", "exam.finish")
    /// At question %d, this button will change to “Finish exam”
    public static func finishHint(_ p1: Int) -> String {
      return ExamStrings.tr("Localizable", "exam.finishHint",p1)
    }
    /// Exam in progress
    public static let inProgressTitle = ExamStrings.tr("Localizable", "exam.inProgressTitle")
    /// Previous
    public static let previous = ExamStrings.tr("Localizable", "exam.previous")
    /// %d%%
    public static func progressPercentage(_ p1: Int) -> String {
      return ExamStrings.tr("Localizable", "exam.progressPercentage",p1)
    }
    /// Question %1$d of %2$d
    public static func questionProgress(_ p1: Int, _ p2: Int) -> String {
      return ExamStrings.tr("Localizable", "exam.questionProgress",p1, p2)
    }
    /// Submit answer
    public static let sendAnswer = ExamStrings.tr("Localizable", "exam.sendAnswer")
    /// Submitting answer…
    public static let sending = ExamStrings.tr("Localizable", "exam.sending")
    /// iOS & %@
    public static func topicBadge(_ p1: Any) -> String {
      return ExamStrings.tr("Localizable", "exam.topicBadge",String(describing: p1))
    }
  }
}
// swiftlint:enable explicit_type_interface function_parameter_count identifier_name line_length
// swiftlint:enable nesting type_body_length type_name

// MARK: - Implementation Details

extension ExamStrings {
  private static func tr(_ table: String, _ key: String, _ args: CVarArg...) -> String {
    let format = Bundle.module.localizedString(forKey: key, value: nil, table: table)
    return String(format: format, locale: Locale.current, arguments: args)
  }
}

// swiftlint:disable convenience_type
// swiftformat:enable all
// swiftlint:enable all
