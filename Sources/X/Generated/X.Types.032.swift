public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateChatConversationResponse: Hashable, Sendable, JSON.Coded {
        public var data: X.CreateChatConversationResponseData?
        public var errors: [X.Problem]?

        public init(data: X.CreateChatConversationResponseData? = nil, errors: [X.Problem]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetChatGroupAdminRequestsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.User]?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?
        public var meta: X.GetChatGroupAdminRequestsResponse.Meta?

        public init(data: [X.User]? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil, meta: X.GetChatGroupAdminRequestsResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
            self.meta = meta
        }
    }
}

extension X.GetChatGroupAdminRequestsResponse {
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
