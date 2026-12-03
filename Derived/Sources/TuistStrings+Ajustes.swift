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
public enum AjustesStrings: Sendable {

  public enum Error: Sendable {
    /// OK
    public static let accept = AjustesStrings.tr("Localizable", "error.accept")
    /// Please try again.
    public static let retry = AjustesStrings.tr("Localizable", "error.retry")
    /// The request could not be completed
    public static let title = AjustesStrings.tr("Localizable", "error.title")
  }

  public enum Exam: Sendable {
    /// Exam in progress
    public static let title = AjustesStrings.tr("Localizable", "exam.title")
  }

  public enum Results: Sendable {
    /// Results
    public static let title = AjustesStrings.tr("Localizable", "results.title")
  }

  public enum Settings: Sendable {
    /// Generate exam
    public static let generate = AjustesStrings.tr("Localizable", "settings.generate")
    /// Generating exam…
    public static let generating = AjustesStrings.tr("Localizable", "settings.generating")
    /// Settings
    public static let title = AjustesStrings.tr("Localizable", "settings.title")

    public enum Difficulty: Sendable {
      /// Advanced
      public static let advanced = AjustesStrings.tr("Localizable", "settings.difficulty.advanced")
      /// Beginner
      public static let beginner = AjustesStrings.tr("Localizable", "settings.difficulty.beginner")
      /// Intermediate
      public static let intermediate = AjustesStrings.tr("Localizable", "settings.difficulty.intermediate")
      /// Difficulty
      public static let title = AjustesStrings.tr("Localizable", "settings.difficulty.title")
    }

    public enum Header: Sendable {
      /// Customize your session to train with real questions.
      public static let subtitle = AjustesStrings.tr("Localizable", "settings.header.subtitle")
      /// Set up your practice
      public static let title = AjustesStrings.tr("Localizable", "settings.header.title")
    }

    public enum Language: Sendable {
      /// English
      public static let english = AjustesStrings.tr("Localizable", "settings.language.english")
      /// Spanish
      public static let spanish = AjustesStrings.tr("Localizable", "settings.language.spanish")
      /// Exam language
      public static let title = AjustesStrings.tr("Localizable", "settings.language.title")
    }

    public enum Topic: Sendable {
      /// Combine
      public static let combine = AjustesStrings.tr("Localizable", "settings.topic.combine")
      /// Concurrency
      public static let concurrency = AjustesStrings.tr("Localizable", "settings.topic.concurrency")
      /// CoreData / SwiftData
      public static let coreDataSwiftData = AjustesStrings.tr("Localizable", "settings.topic.coreDataSwiftData")
      /// Choose an iOS topic
      public static let hint = AjustesStrings.tr("Localizable", "settings.topic.hint")
      /// Memory & ARC
      public static let memoryARC = AjustesStrings.tr("Localizable", "settings.topic.memoryARC")
      /// Notifications
      public static let notifications = AjustesStrings.tr("Localizable", "settings.topic.notifications")
      /// Schemas & Targets
      public static let schemasTargets = AjustesStrings.tr("Localizable", "settings.topic.schemasTargets")
      /// Swift
      public static let swift = AjustesStrings.tr("Localizable", "settings.topic.swift")
      /// SwiftUI
      public static let swiftui = AjustesStrings.tr("Localizable", "settings.topic.swiftui")
      /// Technical topic
      public static let title = AjustesStrings.tr("Localizable", "settings.topic.title")
      /// UIKit
      public static let uikit = AjustesStrings.tr("Localizable", "settings.topic.uikit")
    }
  }
}
// swiftlint:enable explicit_type_interface function_parameter_count identifier_name line_length
// swiftlint:enable nesting type_body_length type_name

// MARK: - Implementation Details

extension AjustesStrings {
  private static func tr(_ table: String, _ key: String, _ args: CVarArg...) -> String {
    let format = Bundle.module.localizedString(forKey: key, value: nil, table: table)
    return String(format: format, locale: Locale.current, arguments: args)
  }
}

// swiftlint:disable convenience_type
// swiftformat:enable all
// swiftlint:enable all
