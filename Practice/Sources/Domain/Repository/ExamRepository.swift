public protocol ExamRepository {
    func generateExam(topic: String, difficulty: String, language: String) async throws -> Exam
    func submitExam(examID: String, answers: [ExamAnswer]) async throws
    func fetchExamResult(examID: String) async throws -> ExamResult
}
