public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetChatConversationKeysResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.ChatConversationKey]?
        public var errors: [X.Problem]?
        public var meta: X.GetChatConversationKeysResponse.Meta?

        public init(data: [X.ChatConversationKey]? = nil, errors: [X.Problem]? = nil, meta: X.GetChatConversationKeysResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.meta = meta
        }
    }
}

extension X.GetChatConversationKeysResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var resultCount: Int64?

        public init(resultCount: Int64? = nil) {
            self.resultCount = resultCount
        }
    }
}
