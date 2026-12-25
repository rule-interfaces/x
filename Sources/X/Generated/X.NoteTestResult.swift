public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NoteTestResult: Hashable, Sendable, JSON.Coded {
        public var evaluationOutcome: [X.NoteTestResult.EvaluationOutcome]?

        public init(evaluationOutcome: [X.NoteTestResult.EvaluationOutcome]? = nil) {
            self.evaluationOutcome = evaluationOutcome
        }
    }
}

extension X.NoteTestResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluationOutcome: Hashable, Sendable, JSON.Coded {
        public var evaluatorScoreBucket: String
        public var evaluatorType: String

        public init(evaluatorScoreBucket: String, evaluatorType: String) {
            self.evaluatorScoreBucket = evaluatorScoreBucket
            self.evaluatorType = evaluatorType
        }
    }
}
