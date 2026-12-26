public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InitializeChatGroupResponseData: Hashable, Sendable, JSON.Coded {
        public var conversationId: String

        public init(conversationId: String) {
            self.conversationId = conversationId
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateChatConversationResponseData: Hashable, Sendable, JSON.Coded {
        public var conversationId: String
        public var conversationKeyChangeSequenceId: String?

        public init(conversationId: String, conversationKeyChangeSequenceId: String? = nil) {
            self.conversationId = conversationId
            self.conversationKeyChangeSequenceId = conversationKeyChangeSequenceId
        }
    }
}
