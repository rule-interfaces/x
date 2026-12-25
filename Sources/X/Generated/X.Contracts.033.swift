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

extension X.API.Chat.Conversations.Invite {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Disable: Disable.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ request: X.API.Chat.Conversations.Invite.Disable.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Invite.Disable.Reply.CreateHeaders, X.DisableChatGroupInviteResponse>
        }
    }
}

extension X.API.Chat.Conversations.Invite.Disable: HTTP.Interface {}

extension X.API.Chat.Conversations.Invite.Disable.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "invite/disable"
        HTTP.Body.json(X.API.Chat.Conversations.Invite.Disable.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Chat.Conversations.Invite.Disable.Reply.CreateHeaders>, HTTP.Reply.JSON<X.DisableChatGroupInviteResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Chat.Conversations.Invite.Disable.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.DisableChatGroupInviteResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Chat.Conversations.Invite.Disable {
    public enum Request {}
}

extension X.API.Chat.Conversations.Invite.Disable.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var actionSignatures: [X.DisableChatGroupInviteActionSignatures]?

        public init(actionSignatures: [X.DisableChatGroupInviteActionSignatures]? = nil) {
            self.actionSignatures = actionSignatures
        }
    }
}

extension X.API.Chat.Conversations.Invite.Disable {
    public enum Reply {}
}

extension X.API.Chat.Conversations.Invite.Disable.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }

        public static var names: [String] { ["api-version", "x-request-id"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
        }

        public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

        public var prefixed: [String: [String: String]] { [:] }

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
}
