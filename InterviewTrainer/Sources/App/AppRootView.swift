import Configuration
import Exam
import Home
import Practice
import Results
import SwiftUI

struct AppRootView: View {
    @State private var isPracticePresented = false

    var body: some View {
        NavigationView {
            ZStack {
                HomeView {
                    isPracticePresented = true
                }

                NavigationLink(
                    destination: PracticeView(
                        configuration: { ConfigurationView(viewModel: $0) },
                        exam: { ExamView(viewModel: $0) },
                        results: { ResultsView(viewModel: $0) }
                    ),
                    isActive: $isPracticePresented
                ) {
                    EmptyView()
                }
                .hidden()
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}
