public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendChatMessageResponseData: Hashable, Sendable, JSON.Coded {
        public var encodedMessageEvent: String
        public var isMessageRequest: Bool
        public var id: String?

        public init(encodedMessageEvent: String, isMessageRequest: Bool, id: String? = nil) {
            self.encodedMessageEvent = encodedMessageEvent
            self.isMessageRequest = isMessageRequest
            self.id = id
        }
    }
}
