public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendChatTypingIndicatorResponseData: Hashable, Sendable, JSON.Coded {
        public var success: Bool

        public init(success: Bool) {
            self.success = success
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnarchiveChatConversationResponseData: Hashable, Sendable, JSON.Coded {
        public var archived: Bool

        public init(archived: Bool) {
            self.archived = archived
        }
    }
}
