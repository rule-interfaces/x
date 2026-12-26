public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddConversationKeysResponseData: Hashable, Sendable, JSON.Coded {
        public var conversationId: String?
        public var sequenceId: String?

        public init(conversationId: String? = nil, sequenceId: String? = nil) {
            self.conversationId = conversationId
            self.sequenceId = sequenceId
        }
    }
}
