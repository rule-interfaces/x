public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListBroadcastsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.Broadcast]?
        public var errors: [X.Problem]?
        public var meta: X.ListBroadcastsResponse.Meta?

        public init(data: [X.Broadcast]? = nil, errors: [X.Problem]? = nil, meta: X.ListBroadcastsResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.meta = meta
        }
    }
}

extension X.ListBroadcastsResponse {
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

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBroadcastResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.CreateBroadcastResponseData?
        public var errors: [X.Problem]?

        public init(data: X.CreateBroadcastResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
