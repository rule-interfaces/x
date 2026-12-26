import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import X_Types
public import X_Types_1

extension XContracts1.Chat.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invite: Invite.Interface, Sendable {
        public protocol Interface {
            var disable: XContracts1.Chat.Conversations.Invite.Disable { get }
            func create(
                id: String,
                _ request: XContracts1.Chat.Conversations.Invite.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Invite.Reply.CreateHeaders, X.EnableChatGroupInviteResponse>
        }
    }
}

extension XContracts1.Chat.Conversations.Invite: HTTP.Interface {}

extension XContracts1.Chat.Conversations.Invite.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "invite"
        HTTP.Body.json(XContracts1.Chat.Conversations.Invite.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.Conversations.Invite.Reply.CreateHeaders>, HTTP.Reply.JSON<X.EnableChatGroupInviteResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.Conversations.Invite.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.EnableChatGroupInviteResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Chat.Conversations.Invite {
    public enum Request {}
}

extension XContracts1.Chat.Conversations.Invite.Request {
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

extension XContracts1.Chat.Conversations.Invite {
    public enum Reply {}
}

extension XContracts1.Chat.Conversations.Invite.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.Conversations.Invite.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.Conversations.Invite.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("api-version")
        public var apiVersion: String?
        @Named("x-request-id")
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}
