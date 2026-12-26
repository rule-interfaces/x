public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MuteChatConversationResponseData: Hashable, Sendable, JSON.Coded {
        public var muted: Bool

        public init(muted: Bool) {
            self.muted = muted
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarkChatConversationReadResponseData: Hashable, Sendable, JSON.Coded {
        public var success: Bool

        public init(success: Bool) {
            self.success = success
        }
    }
}
