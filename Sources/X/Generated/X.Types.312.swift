public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Space: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var creatorId: String?
        public var endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var hostIds: [String]?
        public var id: String?
        public var invitedUserIds: [String]?
        public var isTicketed: Bool?
        public var lang: String?
        public var participantCount: Int64?
        public var scheduledStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var speakerIds: [String]?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: String?
        public var subscriberCount: Int64?
        public var title: String?
        public var topicIds: [String]?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            creatorId: String? = nil,
            endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hostIds: [String]? = nil,
            id: String? = nil,
            invitedUserIds: [String]? = nil,
            isTicketed: Bool? = nil,
            lang: String? = nil,
            participantCount: Int64? = nil,
            scheduledStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            speakerIds: [String]? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: String? = nil,
            subscriberCount: Int64? = nil,
            title: String? = nil,
            topicIds: [String]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createdAt = createdAt
            self.creatorId = creatorId
            self.endedAt = endedAt
            self.hostIds = hostIds
            self.id = id
            self.invitedUserIds = invitedUserIds
            self.isTicketed = isTicketed
            self.lang = lang
            self.participantCount = participantCount
            self.scheduledStart = scheduledStart
            self.speakerIds = speakerIds
            self.startedAt = startedAt
            self.state = state
            self.subscriberCount = subscriberCount
            self.title = title
            self.topicIds = topicIds
            self.updatedAt = updatedAt
        }
    }
}
