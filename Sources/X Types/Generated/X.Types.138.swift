public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteComplianceJobsByIdResponse: Hashable, Sendable, JSON.Coded {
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
    public struct DeleteAllConnectionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.DeleteAllConnectionsResponseData?
        public var errors: [X.Problem]?

        public init(data: X.DeleteAllConnectionsResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
