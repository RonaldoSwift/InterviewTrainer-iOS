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
                        settings: { AjustesSettingsView(viewModel: $0) },
                        exam: { ExamView(viewModel: $0) },
                        results: { ResultsView(viewModel: $0) }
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
