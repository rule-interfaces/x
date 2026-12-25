public import JSON
public import JSON_Macros

extension X {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatConversationInvite: Hashable, Sendable, JSON.Coded {
        public var inviteUrl: String
        public var adminUserId: String?
        public var expiresAt: String?
        public var token: String?
        public var welcomeMessage: String?

        public init(inviteUrl: String, adminUserId: String? = nil, expiresAt: String? = nil, token: String? = nil, welcomeMessage: String? = nil) {
            self.inviteUrl = inviteUrl
            self.adminUserId = adminUserId
            self.expiresAt = expiresAt
            self.token = token
            self.welcomeMessage = welcomeMessage
        }
    }
}
