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
import JSON
public import X_Types
public import X_Types_1

extension XContracts1.Chat.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invites: Invites.Interface, Sendable {
        public protocol Interface {
            func get(
                id: String,
                token: String,
                _ query: XContracts1.Chat.Conversations.Invites.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Invites.Reply.GetHeaders, X.GetChatGroupInviteResponse>
        }
    }
}

extension XContracts1.Chat.Conversations.Invites: HTTP.Interface {}

extension XContracts1.Chat.Conversations.Invites.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/chat/conversations"
        \.id
        "invites"
        \.token
        HTTP.Query.form(XContracts1.Chat.Conversations.Invites.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.Conversations.Invites.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetChatGroupInviteResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.Conversations.Invites.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetChatGroupInviteResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Chat.Conversations.Invites {
    public enum Request {}
}

extension XContracts1.Chat.Conversations.Invites.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("chat_group_invite.fields")
        public var chatGroupInviteFields: X.Joined<XContracts1.Chat.Conversations.Invites.Request.GetQuery.ChatGroupInviteFields>?

        public init(chatGroupInviteFields: X.Joined<XContracts1.Chat.Conversations.Invites.Request.GetQuery.ChatGroupInviteFields>? = nil) {
            self.chatGroupInviteFields = chatGroupInviteFields
        }
    }
}

extension XContracts1.Chat.Conversations.Invites {
    public enum Reply {}
}

extension XContracts1.Chat.Conversations.Invites.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.Conversations.Invites.Request.GetQuery.ChatGroupInviteFields {
    public var description: String { rawValue }
}

extension XContracts1.Chat.Conversations.Invites.Request.GetQuery {
    public enum ChatGroupInviteFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case conversationId = "conversation_id"
        case expiresAt = "expires_at"
        case groupAvatarUrl = "group_avatar_url"
        case groupName = "group_name"
        case inviteUrl = "invite_url"
        case joinState = "join_state"
        case memberCount = "member_count"
        case token
        case welcomeMessage = "welcome_message"
    }
}

extension XContracts1.Chat.Conversations.Invites.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.Conversations.Invites.Reply.GetHeaders {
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
