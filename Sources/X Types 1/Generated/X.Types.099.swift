public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatMessageRequestDetail: Hashable, Sendable, JSON.Coded {
        public var conversationId: String?
        public var conversationKeyEvents: [String]?
        public var hasMoreEvents: Bool?
        public var messageEvents: [String]?
        public var messageRequestState: String?
        public var participantId: String?

        public init(
            conversationId: String? = nil,
            conversationKeyEvents: [String]? = nil,
            hasMoreEvents: Bool? = nil,
            messageEvents: [String]? = nil,
            messageRequestState: String? = nil,
            participantId: String? = nil
        ) {
            self.conversationId = conversationId
            self.conversationKeyEvents = conversationKeyEvents
            self.hasMoreEvents = hasMoreEvents
            self.messageEvents = messageEvents
            self.messageRequestState = messageRequestState
            self.participantId = participantId
        }
    }
}
