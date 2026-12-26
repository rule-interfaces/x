public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import X_Types_1

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DmEvent: Hashable, Sendable, JSON.Coded {
        public var attachments: X.DmEventAttachments?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dmConversationId: String?
        public var entities: X.DmEventEntities?
        public var eventType: String?
        public var id: String?
        public var participantIds: [String]?
        public var referencedPosts: [X.DmEvent.ReferencedPosts]?
        public var senderId: String?
        public var text: String?

        public init(
            attachments: X.DmEventAttachments? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dmConversationId: String? = nil,
            entities: X.DmEventEntities? = nil,
            eventType: String? = nil,
            id: String? = nil,
            participantIds: [String]? = nil,
            referencedPosts: [X.DmEvent.ReferencedPosts]? = nil,
            senderId: String? = nil,
            text: String? = nil
        ) {
            self.attachments = attachments
            self.createdAt = createdAt
            self.dmConversationId = dmConversationId
            self.entities = entities
            self.eventType = eventType
            self.id = id
            self.participantIds = participantIds
            self.referencedPosts = referencedPosts
            self.senderId = senderId
            self.text = text
        }
    }
}

extension X.DmEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReferencedPosts: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
