public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSourceStreamKeyResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.GetSourceStreamKeyResponseData?
        public var errors: [X.Problem]?

        public init(data: X.GetSourceStreamKeyResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSourcesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.ListSourcesResponseData]?
        public var errors: [X.Problem]?
        public var meta: X.ListSourcesResponse.Meta?

        public init(data: [X.ListSourcesResponseData]? = nil, errors: [X.Problem]? = nil, meta: X.ListSourcesResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.meta = meta
        }
    }
}

extension X.ListSourcesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var resultCount: Int64?

        public init(resultCount: Int64? = nil) {
            self.resultCount = resultCount
        }
    }
}
