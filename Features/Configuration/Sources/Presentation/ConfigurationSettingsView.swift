import Ajustes
import Home
import SwiftUI

public struct ConfigurationSettingsView: View {
    @StateObject private var viewModel: ConfigurationSettingsViewModel

    public init(
        onGenerateExam: @escaping ConfigurationSettingsViewModel.GenerateExamAction
    ) {
        _viewModel = StateObject(
            wrappedValue: ConfigurationSettingsViewModel(onGenerateExam: onGenerateExam)
        )
    }

    public var body: some View {
        ScrollView {
            VStack(spacing: 14) {
                introductionCard
                topicCard
                difficultyCard
                languageCard
                generateButton
                    .padding(.top, 8)
            }
            .padding(.horizontal, 16)
            .padding(.top, 12)
            .padding(.bottom, 20)
        }
        .background(AjustesPalette.canvas.ignoresSafeArea())
        .navigationTitle(AjustesStrings.Settings.title)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var introductionCard: some View {
        card {
            HStack(spacing: 16) {
                InterviewTrainerIcon(size: 48)

                VStack(alignment: .leading, spacing: 4) {
                    Text(AjustesStrings.Settings.Header.title)
                        .font(.system(size: 18, weight: .bold))
                        .foregroundStyle(AjustesPalette.primaryText)

                    Text(AjustesStrings.Settings.Header.subtitle)
                        .font(.system(size: 14))
                        .foregroundStyle(AjustesPalette.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer(minLength: 0)
            }
        }
    }

    private var topicCard: some View {
        card {
            VStack(spacing: 12) {
                HStack(spacing: 6) {
                    Image(systemName: "chevron.left.forwardslash.chevron.right")
                        .font(.system(size: 15, weight: .bold))
                        .foregroundStyle(AjustesPalette.blue)
                    Text(AjustesStrings.Settings.Topic.title)
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(AjustesPalette.primaryText)
                    Spacer(minLength: 6)
                    Text(AjustesStrings.Settings.Topic.hint)
                        .font(.system(size: 11, weight: .medium))
                        .foregroundStyle(AjustesPalette.secondaryText)
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)
                }

                VStack(alignment: .leading, spacing: 6) {
                    ForEach(topicRows.indices, id: \.self) { rowIndex in
                        HStack(spacing: 6) {
                            ForEach(topicRows[rowIndex]) { topic in
                                topicButton(topic)
                            }
                            Spacer(minLength: 0)
                        }
                    }
                }
            }
        }
    }

    private var difficultyCard: some View {
        card {
            VStack(spacing: 12) {
                HStack(spacing: 6) {
                    Image(systemName: "speedometer")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(AjustesPalette.blue)
                    Text(AjustesStrings.Settings.Difficulty.title)
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(AjustesPalette.primaryText)
                    Spacer()
                    Text(selectedDifficultyTitle)
                        .font(.system(size: 11, weight: .medium))
                        .foregroundStyle(AjustesPalette.primaryText)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(AjustesPalette.iconTile, in: Capsule())
                }

                HStack(spacing: 8) {
                    ForEach(difficulties) { difficulty in
                        difficultyButton(difficulty)
                    }
                }
            }
        }
    }

    private var languageCard: some View {
        card {
            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 6) {
                    Image(systemName: "character.bubble")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(AjustesPalette.blue)
                    Text(AjustesStrings.Settings.Language.title)
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(AjustesPalette.primaryText)
                }

                HStack(spacing: 8) {
                    languageButton(
                        code: "es",
                        title: AjustesStrings.Settings.Language.spanish,
                        symbol: "checkmark.circle.fill"
                    )
                    languageButton(
                        code: "en",
                        title: AjustesStrings.Settings.Language.english,
                        symbol: "globe"
                    )
                }
            }
        }
    }

    private var generateButton: some View {
        Button {
            Task {
                await viewModel.generateExam()
            }
        } label: {
            HStack(spacing: 10) {
                if viewModel.isLoading {
                    ProgressView()
                        .tint(.white)
                    Text(AjustesStrings.Settings.generating)
                } else {
                    Image(systemName: "play.fill")
                        .font(.system(size: 14, weight: .bold))
                    Text(AjustesStrings.Settings.generate)
                }
            }
            .font(.system(size: 16, weight: .bold))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background(AjustesPalette.blue, in: RoundedRectangle(cornerRadius: 13))
            .shadow(color: AjustesPalette.blue.opacity(0.18), radius: 5, x: 0, y: 3)
        }
        .buttonStyle(.plain)
        .disabled(!viewModel.canGenerate)
    }

    private var topicRows: [[TopicOption]] {
        [
            [
                TopicOption(value: "Swift", title: AjustesStrings.Settings.Topic.swift),
                TopicOption(value: "SwiftUI", title: AjustesStrings.Settings.Topic.swiftui),
                TopicOption(value: "UIKit", title: AjustesStrings.Settings.Topic.uikit),
                TopicOption(value: "Concurrency", title: AjustesStrings.Settings.Topic.concurrency),
            ],
            [
                TopicOption(value: "CoreData / SwiftData", title: AjustesStrings.Settings.Topic.coreDataSwiftData),
                TopicOption(value: "Notificaciones", title: AjustesStrings.Settings.Topic.notifications),
            ],
            [
                TopicOption(value: "Schemas & Targets", title: AjustesStrings.Settings.Topic.schemasTargets),
                TopicOption(value: "Memory & ARC", title: AjustesStrings.Settings.Topic.memoryARC),
            ],
            [
                TopicOption(value: "Combine", title: AjustesStrings.Settings.Topic.combine),
            ],
        ]
    }

    private var difficulties: [DifficultyOption] {
        [
            DifficultyOption(
                value: "beginner",
                title: AjustesStrings.Settings.Difficulty.beginner,
                symbol: "leaf"
            ),
            DifficultyOption(
                value: "intermediate",
                title: AjustesStrings.Settings.Difficulty.intermediate,
                symbol: "bolt.fill"
            ),
            DifficultyOption(
                value: "advanced",
                title: AjustesStrings.Settings.Difficulty.advanced,
                symbol: "flame.fill"
            ),
        ]
    }

    private var selectedDifficultyTitle: String {
        difficulties.first { $0.value == viewModel.difficulty }?.title
            ?? AjustesStrings.Settings.Difficulty.intermediate
    }

    private func topicButton(_ topic: TopicOption) -> some View {
        let isSelected = viewModel.topic == topic.value

        return Button {
            viewModel.topic = topic.value
        } label: {
            Text(topic.title)
                .font(.system(size: 13, weight: .semibold))
                .lineLimit(1)
                .padding(.horizontal, 12)
                .frame(height: 30)
                .foregroundStyle(isSelected ? .white : AjustesPalette.secondaryText)
                .background(
                    isSelected ? AjustesPalette.blue : AjustesPalette.chip,
                    in: Capsule()
                )
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    private func difficultyButton(_ difficulty: DifficultyOption) -> some View {
        let isSelected = viewModel.difficulty == difficulty.value

        return Button {
            viewModel.difficulty = difficulty.value
        } label: {
            VStack(spacing: 5) {
                Image(systemName: difficulty.symbol)
                    .font(.system(size: 16, weight: .bold))
                Text(difficulty.title)
                    .font(.system(size: 13, weight: .semibold))
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)
            }
            .foregroundStyle(isSelected ? .white : AjustesPalette.secondaryText)
            .frame(maxWidth: .infinity)
            .frame(height: 68)
            .background(
                isSelected ? AjustesPalette.blue : AjustesPalette.chip,
                in: RoundedRectangle(cornerRadius: 12)
            )
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    private func languageButton(code: String, title: String, symbol: String) -> some View {
        let isSelected = viewModel.languageCode == code

        return Button {
            viewModel.languageCode = code
        } label: {
            HStack(spacing: 8) {
                Image(systemName: symbol)
                    .font(.system(size: 16, weight: .semibold))
                Text(title)
                    .font(.system(size: 15, weight: .bold))
            }
            .foregroundStyle(isSelected ? .white : AjustesPalette.secondaryText)
            .frame(maxWidth: .infinity)
            .frame(height: 44)
            .background(
                isSelected ? AjustesPalette.blue : AjustesPalette.chip,
                in: RoundedRectangle(cornerRadius: 12)
            )
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    private func card<Content: View>(
        @ViewBuilder content: () -> Content
    ) -> some View {
        content()
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.white, in: RoundedRectangle(cornerRadius: 16))
    }
}

private struct TopicOption: Identifiable {
    let value: String
    let title: String

    var id: String { value }
}

private struct DifficultyOption: Identifiable {
    let value: String
    let title: String
    let symbol: String

    var id: String { value }
}

private enum AjustesPalette {
    static let canvas = Color(red: 0.965, green: 0.973, blue: 0.992)
    static let iconTile = Color(red: 0.86, green: 0.89, blue: 0.99)
    static let chip = Color(red: 0.94, green: 0.955, blue: 0.985)
    static let blue = Color(red: 0.02, green: 0.34, blue: 0.71)
    static let primaryText = Color(red: 0.08, green: 0.14, blue: 0.22)
    static let secondaryText = Color(red: 0.25, green: 0.29, blue: 0.36)
}
