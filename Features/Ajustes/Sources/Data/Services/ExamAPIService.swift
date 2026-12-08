import Foundation

enum ExamAPIError: Error, Equatable, LocalizedError {
    case invalidResponse
    case invalidExamID(String)
    case httpStatus(Int)
    case unsupportedLanguage(String)
    case inconsistentResult

    var errorDescription: String? {
        switch self {
        case .invalidResponse:
            return "El backend devolvió una respuesta inválida."
        case let .invalidExamID(examID):
            return "El identificador del examen no es un UUID válido: \(examID)."
        case let .httpStatus(statusCode):
            return "El backend respondió con el estado HTTP \(statusCode)."
        case let .unsupportedLanguage(language):
            return "El backend devolvió un idioma no compatible: \(language)."
        case .inconsistentResult:
            return "El backend devolvió resultados inconsistentes."
        }
    }
}

final class ExamAPIService {
    private let baseURL: URL
    private let session: URLSession

    init(baseURL: URL = APIConfiguration.baseURL, session: URLSession = .shared) {
        self.baseURL = baseURL
        self.session = session
    }

    func checkHealth() async throws -> HealthResponseDTO {
        let request = makeRequest(path: ["health"], method: "GET")
        return try await send(request)
    }

    func createExam(_ body: CreateExamRequestDTO) async throws -> ExamCreateResponseDTO {
        let encodedBody = try JSONEncoder().encode(body)
        let request = makeRequest(path: ["exams"], method: "POST", body: encodedBody)
        return try await send(request)
    }

    func fetchExam(examID: UUID) async throws -> ExamReadResponseDTO {
        let request = makeRequest(path: ["exams", examID.uuidString], method: "GET")
        return try await send(request)
    }

    func submitAnswer(
        examID: UUID,
        answer: AnswerRequestDTO
    ) async throws -> SubmitAnswerResponseDTO {
        let body = try JSONEncoder().encode(answer)
        let request = makeRequest(
            path: ["exams", examID.uuidString, "answers"],
            method: "POST",
            body: body
        )
        return try await send(request)
    }

    func fetchExamSummary(examID: UUID) async throws -> ExamSummaryResponseDTO {
        let request = makeRequest(
            path: ["exams", examID.uuidString, "summary"],
            method: "GET"
        )
        return try await send(request)
    }

    private func makeRequest(path: [String], method: String, body: Data? = nil) -> URLRequest {
        let url = path.reduce(baseURL) { $0.appendingPathComponent($1) }
        var request = URLRequest(url: url)
        request.httpMethod = method
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = body
        return request
    }

    private func send<Response: Decodable>(_ request: URLRequest) async throws -> Response {
        let (data, response) = try await session.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw ExamAPIError.invalidResponse
        }
        guard (200..<300).contains(httpResponse.statusCode) else {
            throw ExamAPIError.httpStatus(httpResponse.statusCode)
        }

        return try JSONDecoder().decode(Response.self, from: data)
    }

}
