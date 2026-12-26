public import JSON
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetChatConversationEventsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [X.ChatMessageEvent]?
        public var errors: [X.Problem]?
        public var meta: X.GetChatConversationEventsResponse.Meta?

        public init(data: [X.ChatMessageEvent]? = nil, errors: [X.Problem]? = nil, meta: X.GetChatConversationEventsResponse.Meta? = nil) {
            self.data = data
            self.errors = errors
            self.meta = meta
        }
    }
}

extension X.GetChatConversationEventsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var conversationKeyEvents: [String]?
        public var hasMore: Bool?
        public var nextToken: String?
        public var resultCount: Int32?

        public init(conversationKeyEvents: [String]? = nil, hasMore: Bool? = nil, nextToken: String? = nil, resultCount: Int32? = nil) {
            self.conversationKeyEvents = conversationKeyEvents
            self.hasMore = hasMore
            self.nextToken = nextToken
            self.resultCount = resultCount
        }
    }
}
