public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteChatConversationMessageTtlResponseData: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool

        public init(deleted: Bool) {
            self.deleted = deleted
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateChatConversationMessageTtlResponseData: Hashable, Sendable, JSON.Coded {
        public var updated: Bool

        public init(updated: Bool) {
            self.updated = updated
        }
    }
}
