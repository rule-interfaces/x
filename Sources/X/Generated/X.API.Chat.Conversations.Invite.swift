public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Chat.Conversations {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invite: Invite.Interface, Sendable {
        public protocol Interface {
            var disable: X.API.Chat.Conversations.Invite.Disable { get }
            func create(id: String, _ request: X.API.Chat.Conversations.Invite.Request.Create) async throws(X.Failure) -> X.EnableChatGroupInviteResponse
        }
    }
}

extension X.API.Chat.Conversations.Invite: HTTP.Interface {}

extension X.API.Chat.Conversations.Invite.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "invite"
        HTTP.Body.json(X.API.Chat.Conversations.Invite.Request.Create.self)
    }
}

extension X.API.Chat.Conversations.Invite {
    public enum Request {}
}

extension X.API.Chat.Conversations.Invite.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var actionSignatures: [X.EnableChatGroupInviteActionSignatures]?
        public var affiliateUserId: String?
        public var decryptedAvatarUrl: String?
        public var decryptedTitle: String?
        public var inviteUrl: String?
        public var validityDurationMsec: String?
        public var validityExpiryTimestampMsec: String?
        public var welcomeMessage: String?

        public init(
            actionSignatures: [X.EnableChatGroupInviteActionSignatures]? = nil,
            affiliateUserId: String? = nil,
            decryptedAvatarUrl: String? = nil,
            decryptedTitle: String? = nil,
            inviteUrl: String? = nil,
            validityDurationMsec: String? = nil,
            validityExpiryTimestampMsec: String? = nil,
            welcomeMessage: String? = nil
        ) {
            self.actionSignatures = actionSignatures
            self.affiliateUserId = affiliateUserId
            self.decryptedAvatarUrl = decryptedAvatarUrl
            self.decryptedTitle = decryptedTitle
            self.inviteUrl = inviteUrl
            self.validityDurationMsec = validityDurationMsec
            self.validityExpiryTimestampMsec = validityExpiryTimestampMsec
            self.welcomeMessage = welcomeMessage
        }
    }
}
