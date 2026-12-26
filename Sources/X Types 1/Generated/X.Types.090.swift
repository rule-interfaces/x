public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatPinnedMessage: Hashable, Sendable, JSON.Coded {
        public var encodedEvent: String?

        public init(encodedEvent: String? = nil) {
            self.encodedEvent = encodedEvent
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateChatConversationScreenCaptureResponseData: Hashable, Sendable, JSON.Coded {
        public var blocking: Bool?
        public var detection: Bool?

        public init(blocking: Bool? = nil, detection: Bool? = nil) {
            self.blocking = blocking
            self.detection = detection
        }
    }
}
