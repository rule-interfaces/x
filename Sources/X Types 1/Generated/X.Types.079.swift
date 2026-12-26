public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatGroupInvite: Hashable, Sendable, JSON.Coded {
        public var conversationId: String?
        public var expiresAt: String?
        public var groupAvatarUrl: String?
        public var groupName: String?
        public var inviteUrl: String?
        public var joinState: String?
        public var memberCount: Int64?
        public var token: String?
        public var welcomeMessage: String?

        public init(
            conversationId: String? = nil,
            expiresAt: String? = nil,
            groupAvatarUrl: String? = nil,
            groupName: String? = nil,
            inviteUrl: String? = nil,
            joinState: String? = nil,
            memberCount: Int64? = nil,
            token: String? = nil,
            welcomeMessage: String? = nil
        ) {
            self.conversationId = conversationId
            self.expiresAt = expiresAt
            self.groupAvatarUrl = groupAvatarUrl
            self.groupName = groupName
            self.inviteUrl = inviteUrl
            self.joinState = joinState
            self.memberCount = memberCount
            self.token = token
            self.welcomeMessage = welcomeMessage
        }
    }
}
