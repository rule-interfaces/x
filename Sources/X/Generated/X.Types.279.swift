public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDirectMessagesByParticipantIdResponseData: Hashable, Sendable, JSON.Coded {
        public var dmConversationId: String
        public var dmEventId: String

        public init(dmConversationId: String, dmEventId: String) {
            self.dmConversationId = dmConversationId
            self.dmEventId = dmEventId
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDirectMessagesConversationMessageAttachments: Hashable, Sendable, JSON.Coded {
        public var mediaId: String

        public init(mediaId: String) {
            self.mediaId = mediaId
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDirectMessagesConversationResponseData: Hashable, Sendable, JSON.Coded {
        public var dmConversationId: String
        public var dmEventId: String

        public init(dmConversationId: String, dmEventId: String) {
            self.dmConversationId = dmConversationId
            self.dmEventId = dmEventId
        }
    }
}
