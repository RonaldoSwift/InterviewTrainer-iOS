enum PracticeAssembly {
    static func makeRepository() -> ExamRepository {
        DefaultExamRepository(apiService: ExamAPIService())
    }
}
