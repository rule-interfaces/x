public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetChatConversationsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.ChatConversation]?
        public var errors: [X.Problem]?
        public var includes: X.Expansions?
        public var meta: X.GetChatConversationsResponse.Meta?

        public init(data: [X.ChatConversation]? = nil, errors: [X.Problem]? = nil, includes: X.Expansions? = nil, meta: X.GetChatConversationsResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.includes = includes
            self.meta = meta
        }
    }
}

extension X.GetChatConversationsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var hasMessageRequests: Bool?
        public var hasMore: Bool?
        public var nextToken: String?
        public var resultCount: Int32?

        public init(hasMessageRequests: Bool? = nil, hasMore: Bool? = nil, nextToken: String? = nil, resultCount: Int32? = nil) {
            self.hasMessageRequests = hasMessageRequests
            self.hasMore = hasMore
            self.nextToken = nextToken
            self.resultCount = resultCount
        }
    }
}
