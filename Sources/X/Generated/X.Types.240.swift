public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateChatGroupJoinRequestResponseData: Hashable, Sendable, JSON.Coded {
        public var requested: Bool

        public init(requested: Bool) {
            self.requested = requested
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatConversationKey: Hashable, Sendable, JSON.Coded {
        public var conversationId: String?
        public var encodedEvent: String?
        public var keyVersion: String?

        public init(conversationId: String? = nil, encodedEvent: String? = nil, keyVersion: String? = nil) {
            self.conversationId = conversationId
            self.encodedEvent = encodedEvent
            self.keyVersion = keyVersion
        }
    }
}
