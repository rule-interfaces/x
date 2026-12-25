public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetChatConversationPinnedMessagesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.ChatPinnedMessage]?
        public var errors: [X.Problem]?
        public var meta: X.GetChatConversationPinnedMessagesResponse.Meta?

        public init(data: [X.ChatPinnedMessage]? = nil, errors: [X.Problem]? = nil, meta: X.GetChatConversationPinnedMessagesResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.meta = meta
        }
    }
}

extension X.GetChatConversationPinnedMessagesResponse {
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
