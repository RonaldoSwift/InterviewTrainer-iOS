import SwiftUI

public struct AjustesView<SettingsContent: View, ExamContent: View, ResultsContent: View>: View {
    @StateObject private var viewModel = AjustesViewModel()
    private let settingsContent: (AjustesViewModel) -> SettingsContent
    private let examContent: (AjustesViewModel) -> ExamContent
    private let resultsContent: (AjustesViewModel) -> ResultsContent

    public init(
        @ViewBuilder settings: @escaping (AjustesViewModel) -> SettingsContent,
        @ViewBuilder exam: @escaping (AjustesViewModel) -> ExamContent,
        @ViewBuilder results: @escaping (AjustesViewModel) -> ResultsContent
    ) {
        settingsContent = settings
        examContent = exam
        resultsContent = results
    }

    public var body: some View {
        Group {
            switch viewModel.screen {
            case .configuration:
                settingsContent(viewModel)
            case .exam:
                examContent(viewModel)
            case .results:
                resultsContent(viewModel)
            }
        }
        .navigationTitle(navigationTitle)
        .alert(
            AjustesStrings.Error.title,
            isPresented: Binding(
                get: { viewModel.errorMessage != nil },
                set: { isPresented in
                    if !isPresented {
                        viewModel.clearError()
                    }
                }
            )
        ) {
            Button(AjustesStrings.Error.accept, role: .cancel) {
                viewModel.clearError()
            }
        } message: {
            Text(viewModel.errorMessage ?? AjustesStrings.Error.retry)
        }
    }

    private var navigationTitle: String {
        switch viewModel.screen {
        case .configuration:
            return AjustesStrings.Settings.title
        case .exam:
            return AjustesStrings.Exam.title
        case .results:
            return AjustesStrings.Results.title
        }
    }
}
