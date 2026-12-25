public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetChatMessageRequestsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.ChatMessageRequest]?
        public var errors: [X.Problem]?
        public var meta: X.GetChatMessageRequestsResponse.Meta?

        public init(data: [X.ChatMessageRequest]? = nil, errors: [X.Problem]? = nil, meta: X.GetChatMessageRequestsResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.meta = meta
        }
    }
}

extension X.GetChatMessageRequestsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var nextToken: String?
        public var resultCount: Int64?
        public var totalCount: Int64?

        public init(nextToken: String? = nil, resultCount: Int64? = nil, totalCount: Int64? = nil) {
            self.nextToken = nextToken
            self.resultCount = resultCount
            self.totalCount = totalCount
        }
    }
}
