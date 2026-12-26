public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateChatGroupResponseData: Hashable, Sendable, JSON.Coded {
        public var updated: Bool
        public var conversationKeyChangeSequenceId: String?

        public init(updated: Bool, conversationKeyChangeSequenceId: String? = nil) {
            self.updated = updated
            self.conversationKeyChangeSequenceId = conversationKeyChangeSequenceId
        }
    }
}
