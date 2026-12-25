public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnarchiveChatConversationLegacyResponseData: Hashable, Sendable, JSON.Coded {
        public var archived: Bool

        public init(archived: Bool) {
            self.archived = archived
        }
    }
}

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatMessageEvent: Hashable, Sendable, JSON.Coded {
        public var conversationId: String?
        public var conversationKeyVersion: String?
        public var conversationToken: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var encodedEvent: String?
        public var id: String?
        public var isTrusted: Bool?
        public var messageEventSignature: JSON?
        public var previousId: String?
        public var senderId: String?

        public init(
            conversationId: String? = nil,
            conversationKeyVersion: String? = nil,
            conversationToken: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            encodedEvent: String? = nil,
            id: String? = nil,
            isTrusted: Bool? = nil,
            messageEventSignature: JSON? = nil,
            previousId: String? = nil,
            senderId: String? = nil
        ) {
            self.conversationId = conversationId
            self.conversationKeyVersion = conversationKeyVersion
            self.conversationToken = conversationToken
            self.createdAt = createdAt
            self.encodedEvent = encodedEvent
            self.id = id
            self.isTrusted = isTrusted
            self.messageEventSignature = messageEventSignature
            self.previousId = previousId
            self.senderId = senderId
        }
    }
}
