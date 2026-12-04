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
public enum ResumenStrings: Sendable {

  public enum Resumen: Sendable {
    /// Passed • Strong Level
    public static let approval = ResumenStrings.tr("Localizable", "resumen.approval")
    /// Back
    public static let back = ResumenStrings.tr("Localizable", "resumen.back")
    /// Swift & Architecture
    public static let category = ResumenStrings.tr("Localizable", "resumen.category")
    /// Completed today, 18:30
    public static let completedAt = ResumenStrings.tr("Localizable", "resumen.completedAt")
    /// Correct
    public static let correctAnswers = ResumenStrings.tr("Localizable", "resumen.correctAnswers")
    /// %d of %d answers correct
    public static func correctCount(_ p1: Int, _ p2: Int) -> String {
      return ResumenStrings.tr("Localizable", "resumen.correctCount",p1, p2)
    }
    /// Evaluation progress
    public static let evaluationProgress = ResumenStrings.tr("Localizable", "resumen.evaluationProgress")
    /// Memory & ARC in Swift
    public static let examTitle = ResumenStrings.tr("Localizable", "resumen.examTitle")
    /// Errors
    public static let incorrectAnswers = ResumenStrings.tr("Localizable", "resumen.incorrectAnswers")
    /// %d items
    public static func itemCount(_ p1: Int) -> String {
      return ResumenStrings.tr("Localizable", "resumen.itemCount",p1)
    }
    /// English
    public static let language = ResumenStrings.tr("Localizable", "resumen.language")
    /// Intermediate
    public static let level = ResumenStrings.tr("Localizable", "resumen.level")
    /// 8/10 pts
    public static let points = ResumenStrings.tr("Localizable", "resumen.points")
    /// Question details
    public static let questionDetails = ResumenStrings.tr("Localizable", "resumen.questionDetails")
    /// Repeat practice
    public static let repeatPractice = ResumenStrings.tr("Localizable", "resumen.repeatPractice")
    /// Review detailed answers
    public static let reviewAnswers = ResumenStrings.tr("Localizable", "resumen.reviewAnswers")
    /// Summary
    public static let title = ResumenStrings.tr("Localizable", "resumen.title")
    /// Total
    public static let total = ResumenStrings.tr("Localizable", "resumen.total")

    public enum Questions: Sendable {
      /// What keyword is used to create an actor in Swift?
      public static let actorKeyword = ResumenStrings.tr("Localizable", "resumen.questions.actorKeyword")
      /// Your answer: final class
      public static let actorKeywordDetail = ResumenStrings.tr("Localizable", "resumen.questions.actorKeywordDetail")
      /// How does ARC handle weak references?
      public static let arcReferences = ResumenStrings.tr("Localizable", "resumen.questions.arcReferences")
      /// Automatically set to nil
      public static let arcReferencesDetail = ResumenStrings.tr("Localizable", "resumen.questions.arcReferencesDetail")
      /// Correct
      public static let correct = ResumenStrings.tr("Localizable", "resumen.questions.correct")
      /// Incorrect
      public static let incorrect = ResumenStrings.tr("Localizable", "resumen.questions.incorrect")
      /// When should you use a TaskGroup in Swift Concurrency?
      public static let taskGroup = ResumenStrings.tr("Localizable", "resumen.questions.taskGroup")
      /// Dynamic parallel tasks
      public static let taskGroupDetail = ResumenStrings.tr("Localizable", "resumen.questions.taskGroupDetail")
      /// What happens if you access a released unowned reference?
      public static let unownedReference = ResumenStrings.tr("Localizable", "resumen.questions.unownedReference")
      /// Runtime fatal error
      public static let unownedReferenceDetail = ResumenStrings.tr("Localizable", "resumen.questions.unownedReferenceDetail")
      /// What is the difference between a struct and a class in Swift?
      public static let valueTypes = ResumenStrings.tr("Localizable", "resumen.questions.valueTypes")
      /// Value types vs. reference types
      public static let valueTypesDetail = ResumenStrings.tr("Localizable", "resumen.questions.valueTypesDetail")
    }
  }
}
// swiftlint:enable explicit_type_interface function_parameter_count identifier_name line_length
// swiftlint:enable nesting type_body_length type_name

// MARK: - Implementation Details

extension ResumenStrings {
  private static func tr(_ table: String, _ key: String, _ args: CVarArg...) -> String {
    let format = Bundle.module.localizedString(forKey: key, value: nil, table: table)
    return String(format: format, locale: Locale.current, arguments: args)
  }
}

// swiftlint:disable convenience_type
// swiftformat:enable all
// swiftlint:enable all
