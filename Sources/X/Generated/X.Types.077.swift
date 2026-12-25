public import JSON
public import JSON_Macros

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

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetConnectionHistoryResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.Connection]?
        public var errors: [X.Problem]?
        public var meta: X.GetConnectionHistoryResponse.Meta?

        public init(data: [X.Connection]? = nil, errors: [X.Problem]? = nil, meta: X.GetConnectionHistoryResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.meta = meta
        }
    }
}

extension X.GetConnectionHistoryResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var nextToken: String?
        public var resultCount: Int64?

        public init(nextToken: String? = nil, resultCount: Int64? = nil) {
            self.nextToken = nextToken
            self.resultCount = resultCount
        }
    }
}
