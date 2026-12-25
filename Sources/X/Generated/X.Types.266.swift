public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnmuteChatConversationResponseData: Hashable, Sendable, JSON.Coded {
        public var muted: Bool

        public init(muted: Bool) {
            self.muted = muted
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarkChatConversationUnreadResponseData: Hashable, Sendable, JSON.Coded {
        public var success: Bool

        public init(success: Bool) {
            self.success = success
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatMediaUploadInitializeResponseData: Hashable, Sendable, JSON.Coded {
        public var conversationId: String
        public var mediaHashKey: String
        public var sessionId: String

        public init(conversationId: String, mediaHashKey: String, sessionId: String) {
            self.conversationId = conversationId
            self.mediaHashKey = mediaHashKey
            self.sessionId = sessionId
        }
    }
}
