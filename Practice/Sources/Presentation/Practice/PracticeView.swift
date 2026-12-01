import SwiftUI

public struct PracticeView<ConfigurationContent: View, ExamContent: View, ResultsContent: View>: View {
    @StateObject private var viewModel = PracticeViewModel()
    private let configurationContent: (PracticeViewModel) -> ConfigurationContent
    private let examContent: (PracticeViewModel) -> ExamContent
    private let resultsContent: (PracticeViewModel) -> ResultsContent

    public init(
        @ViewBuilder configuration: @escaping (PracticeViewModel) -> ConfigurationContent,
        @ViewBuilder exam: @escaping (PracticeViewModel) -> ExamContent,
        @ViewBuilder results: @escaping (PracticeViewModel) -> ResultsContent
    ) {
        configurationContent = configuration
        examContent = exam
        resultsContent = results
    }

    public var body: some View {
        Group {
            switch viewModel.screen {
            case .configuration:
                configurationContent(viewModel)
            case .exam:
                examContent(viewModel)
            case .results:
                resultsContent(viewModel)
            }
        }
        .navigationTitle(navigationTitle)
        .alert(
            "No se pudo completar la solicitud",
            isPresented: Binding(
                get: { viewModel.errorMessage != nil },
                set: { isPresented in
                    if !isPresented {
                        viewModel.clearError()
                    }
                }
            )
        ) {
            Button("Aceptar", role: .cancel) {
                viewModel.clearError()
            }
        } message: {
            Text(viewModel.errorMessage ?? "Inténtalo nuevamente.")
        }
    }

    private var navigationTitle: String {
        switch viewModel.screen {
        case .configuration:
            return "Configurar práctica"
        case .exam:
            return "Práctica"
        case .results:
            return "Resultados"
        }
    }
}
