public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadComplianceJobSubmissionResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.ComplianceJob?
        public var errors: [X.Problem]?

        public init(data: X.ComplianceJob? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
