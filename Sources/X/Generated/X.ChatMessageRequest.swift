public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatMessageRequest: Hashable, Sendable, JSON.Coded {
        public var conversationId: String?
        public var conversationKeyEvents: [String]?
        public var encodedMessageCreateEvent: String?
        public var hasMoreEvents: Bool?
        public var messageEvents: [String]?
        public var senderId: String?
        public var senderRecentlyModifiedProfile: Bool?
        public var socialProofUserIds: [String]?

        public init(
            conversationId: String? = nil,
            conversationKeyEvents: [String]? = nil,
            encodedMessageCreateEvent: String? = nil,
            hasMoreEvents: Bool? = nil,
            messageEvents: [String]? = nil,
            senderId: String? = nil,
            senderRecentlyModifiedProfile: Bool? = nil,
            socialProofUserIds: [String]? = nil
        ) {
            self.conversationId = conversationId
            self.conversationKeyEvents = conversationKeyEvents
            self.encodedMessageCreateEvent = encodedMessageCreateEvent
            self.hasMoreEvents = hasMoreEvents
            self.messageEvents = messageEvents
            self.senderId = senderId
            self.senderRecentlyModifiedProfile = senderRecentlyModifiedProfile
            self.socialProofUserIds = socialProofUserIds
        }
    }
}
