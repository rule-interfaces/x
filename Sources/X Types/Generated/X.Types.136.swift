public import JSON
public import JSON_Macros
public import X_Types_1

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
        public var resultCount: Int32?

        public init(resultCount: Int32? = nil) {
            self.resultCount = resultCount
        }
    }
}
