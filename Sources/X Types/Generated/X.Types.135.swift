public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCommunitiesByIdResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.Community?
        public var errors: [X.Problem]?

        public init(data: X.Community? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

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
