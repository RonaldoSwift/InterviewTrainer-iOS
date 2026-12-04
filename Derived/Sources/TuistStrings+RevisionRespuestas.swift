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
public enum RevisionRespuestasStrings: Sendable {

  public enum Review: Sendable {
    /// Back
    public static let back = RevisionRespuestasStrings.tr("Localizable", "review.back")
    /// Back to summary
    public static let backToSummary = RevisionRespuestasStrings.tr("Localizable", "review.backToSummary")
    /// Correct
    public static let correct = RevisionRespuestasStrings.tr("Localizable", "review.correct")
    /// Correct answer
    public static let correctAnswer = RevisionRespuestasStrings.tr("Localizable", "review.correctAnswer")
    /// %d of %d correct
    public static func correctCount(_ p1: Int, _ p2: Int) -> String {
      return RevisionRespuestasStrings.tr("Localizable", "review.correctCount",p1, p2)
    }
    /// iOS Mock Exam • Senior Level
    public static let examDescription = RevisionRespuestasStrings.tr("Localizable", "review.examDescription")
    /// Explanation
    public static let explanation = RevisionRespuestasStrings.tr("Localizable", "review.explanation")
    /// Incorrect
    public static let incorrect = RevisionRespuestasStrings.tr("Localizable", "review.incorrect")
    /// %d questions
    public static func questionCount(_ p1: Int) -> String {
      return RevisionRespuestasStrings.tr("Localizable", "review.questionCount",p1)
    }
    /// Question %d
    public static func questionNumber(_ p1: Int) -> String {
      return RevisionRespuestasStrings.tr("Localizable", "review.questionNumber",p1)
    }
    /// %d%%
    public static func scorePercentage(_ p1: Int) -> String {
      return RevisionRespuestasStrings.tr("Localizable", "review.scorePercentage",p1)
    }
    /// Answer Review
    public static let title = RevisionRespuestasStrings.tr("Localizable", "review.title")
    /// Your answer
    public static let yourAnswer = RevisionRespuestasStrings.tr("Localizable", "review.yourAnswer")

    public enum Filters: Sendable {
      /// All (%d)
      public static func all(_ p1: Int) -> String {
        return RevisionRespuestasStrings.tr("Localizable", "review.filters.all",p1)
      }
      /// Correct (%d)
      public static func correct(_ p1: Int) -> String {
        return RevisionRespuestasStrings.tr("Localizable", "review.filters.correct",p1)
      }
      /// Incorrect (%d)
      public static func incorrect(_ p1: Int) -> String {
        return RevisionRespuestasStrings.tr("Localizable", "review.filters.incorrect",p1)
      }
    }

    public enum Questions: Sendable {
      /// Architecture
      public static let architecture = RevisionRespuestasStrings.tr("Localizable", "review.questions.architecture")
      /// Optimize API responses specifically for mobile UI needs, reducing over-fetching.
      public static let bffAnswer = RevisionRespuestasStrings.tr("Localizable", "review.questions.bffAnswer")
      /// A BFF acts as an intermediary layer dedicated to the mobile experience. It can aggregate multiple microservices into a single call, adapt payloads to screen size, and improve latency on cellular networks.
      public static let bffExplanation = RevisionRespuestasStrings.tr("Localizable", "review.questions.bffExplanation")
      /// What is the main advantage of using the BFF (Backend for Frontend) pattern in iOS mobile applications?
      public static let bffPrompt = RevisionRespuestasStrings.tr("Localizable", "review.questions.bffPrompt")
      /// Concurrency
      public static let concurrency = RevisionRespuestasStrings.tr("Localizable", "review.questions.concurrency")
      /// @MainActor
      public static let mainActor = RevisionRespuestasStrings.tr("Localizable", "review.questions.mainActor")
      /// It runs the code on a high-priority background thread to avoid blocking.
      public static let mainActorAnswer = RevisionRespuestasStrings.tr("Localizable", "review.questions.mainActorAnswer")
      /// It guarantees the code runs on the main thread, which is ideal for updating the UI.
      public static let mainActorCorrectAnswer = RevisionRespuestasStrings.tr("Localizable", "review.questions.mainActorCorrectAnswer")
      /// @MainActor is a global actor that ensures at compile time that annotated properties and methods execute on the main dispatch queue, preventing race conditions when modifying SwiftUI or UIKit views.
      public static let mainActorExplanation = RevisionRespuestasStrings.tr("Localizable", "review.questions.mainActorExplanation")
      /// In Swift Concurrency, what does using the 
      public static let mainActorPromptPrefix = RevisionRespuestasStrings.tr("Localizable", "review.questions.mainActorPromptPrefix")
      ///  attribute on a class or function guarantee?
      public static let mainActorPromptSuffix = RevisionRespuestasStrings.tr("Localizable", "review.questions.mainActorPromptSuffix")
    }
  }
}
// swiftlint:enable explicit_type_interface function_parameter_count identifier_name line_length
// swiftlint:enable nesting type_body_length type_name

// MARK: - Implementation Details

extension RevisionRespuestasStrings {
  private static func tr(_ table: String, _ key: String, _ args: CVarArg...) -> String {
    let format = Bundle.module.localizedString(forKey: key, value: nil, table: table)
    return String(format: format, locale: Locale.current, arguments: args)
  }
}

// swiftlint:disable convenience_type
// swiftformat:enable all
// swiftlint:enable all
