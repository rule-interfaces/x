public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteChatMessagesResponseData: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool

        public init(deleted: Bool) {
            self.deleted = deleted
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendChatMessageContentMessage: Hashable, Sendable, JSON.Coded {
        public var text: String

        public init(text: String) {
            self.text = text
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendChatMessageContentReactionAdd: Hashable, Sendable, JSON.Coded {
        public var emoji: String
        public var eventId: String

        public init(emoji: String, eventId: String) {
            self.emoji = emoji
            self.eventId = eventId
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendChatMessageContentReactionRemove: Hashable, Sendable, JSON.Coded {
        public var emoji: String
        public var eventId: String

        public init(emoji: String, eventId: String) {
            self.emoji = emoji
            self.eventId = eventId
        }
    }
}
