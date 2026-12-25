public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JoinCallResponseDataCall: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var conversationId: String?
        public var createdAt: String?
        public var hostId: String?
        public var joinPolicy: String?
        public var joinUrl: String?
        public var participantCount: Int64?
        public var title: String?
        public var viewerMayJoin: Bool?

        public init(
            id: String,
            conversationId: String? = nil,
            createdAt: String? = nil,
            hostId: String? = nil,
            joinPolicy: String? = nil,
            joinUrl: String? = nil,
            participantCount: Int64? = nil,
            title: String? = nil,
            viewerMayJoin: Bool? = nil
        ) {
            self.id = id
            self.conversationId = conversationId
            self.createdAt = createdAt
            self.hostId = hostId
            self.joinPolicy = joinPolicy
            self.joinUrl = joinUrl
            self.participantCount = participantCount
            self.title = title
            self.viewerMayJoin = viewerMayJoin
        }
    }
}
