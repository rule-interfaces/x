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
