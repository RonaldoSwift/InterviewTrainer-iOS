enum AjustesAssembly {
    static func makeRepository() -> ExamRepository {
        DefaultExamRepository(apiService: ExamAPIService())
    }
}
