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
public enum HomeStrings: Sendable {

  public enum Home: Sendable {
    /// InterviewTrainer
    public static let brand = HomeStrings.tr("Localizable", "home.brand")
    /// Practice with interactive technical exams tailored to your level and get immediate feedback.
    public static let description = HomeStrings.tr("Localizable", "home.description")
    /// Get ready for your next technical interview
    public static let headline = HomeStrings.tr("Localizable", "home.headline")
    /// Start practicing
    public static let startPractice = HomeStrings.tr("Localizable", "home.startPractice")

    public enum Navigation: Sendable {
      /// Home
      public static let title = HomeStrings.tr("Localizable", "home.navigation.title")
    }
  }
}
// swiftlint:enable explicit_type_interface function_parameter_count identifier_name line_length
// swiftlint:enable nesting type_body_length type_name

// MARK: - Implementation Details

extension HomeStrings {
  private static func tr(_ table: String, _ key: String, _ args: CVarArg...) -> String {
    let format = Bundle.module.localizedString(forKey: key, value: nil, table: table)
    return String(format: format, locale: Locale.current, arguments: args)
  }
}

// swiftlint:disable convenience_type
// swiftformat:enable all
// swiftlint:enable all
