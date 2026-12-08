import Ajustes
import Configuration
import Exam
import Home
import Results
import SwiftUI

struct AppRootView: View {
    @State private var isAjustesPresented = false

    var body: some View {
        NavigationView {
            ZStack {
                HomeView {
                    isAjustesPresented = true
                }

                NavigationLink(
                    destination: AjustesView(
                        settings: { viewModel in
                            ConfigurationSettingsView { topic, difficulty, language in
                                await viewModel.generateExam(
                                    topic: topic,
                                    difficulty: difficulty,
                                    language: language
                                )
                            }
                        },
                        exam: { viewModel in
                            ExamView(exam: viewModel.exam) { answers in
                                await viewModel.submitExam(answers: answers)
                            }
                        },
                        results: { viewModel in
                            ResultsView(result: viewModel.examResult)
                        }
                    ),
                    isActive: $isAjustesPresented
                ) {
                    EmptyView()
                }
                .hidden()
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}
