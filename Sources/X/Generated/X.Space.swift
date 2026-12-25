public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Space: Hashable, Sendable, JSON.Coded {
        public var createdAt: String?
        public var creatorId: String?
        public var endedAt: String?
        public var hostIds: [String]?
        public var id: String?
        public var invitedUserIds: [String]?
        public var isTicketed: Bool?
        public var lang: String?
        public var participantCount: Int64?
        public var scheduledStart: String?
        public var speakerIds: [String]?
        public var startedAt: String?
        public var state: String?
        public var subscriberCount: Int64?
        public var title: String?
        public var topicIds: [String]?
        public var updatedAt: String?

        public init(
            createdAt: String? = nil,
            creatorId: String? = nil,
            endedAt: String? = nil,
            hostIds: [String]? = nil,
            id: String? = nil,
            invitedUserIds: [String]? = nil,
            isTicketed: Bool? = nil,
            lang: String? = nil,
            participantCount: Int64? = nil,
            scheduledStart: String? = nil,
            speakerIds: [String]? = nil,
            startedAt: String? = nil,
            state: String? = nil,
            subscriberCount: Int64? = nil,
            title: String? = nil,
            topicIds: [String]? = nil,
            updatedAt: String? = nil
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
