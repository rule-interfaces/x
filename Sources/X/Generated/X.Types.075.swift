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

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetComplianceJobsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.ComplianceJob]?
        public var errors: [X.Problem]?
        public var meta: X.GetComplianceJobsResponse.Meta?

        public init(data: [X.ComplianceJob]? = nil, errors: [X.Problem]? = nil, meta: X.GetComplianceJobsResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.meta = meta
        }
    }
}

extension X.GetComplianceJobsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var resultCount: Int64?

        public init(resultCount: Int64? = nil) {
            self.resultCount = resultCount
        }
    }
}
