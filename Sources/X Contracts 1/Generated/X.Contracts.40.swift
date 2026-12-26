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
    public struct JoinRequests: JoinRequests.Interface, Sendable {
        public protocol Interface {
            var reject: XContracts1.Chat.Conversations.JoinRequests.Reject { get }
            func accept(
                id: String,
                _ request: XContracts1.Chat.Conversations.JoinRequests.Request.Accept
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.JoinRequests.Reply.AcceptHeaders, X.CreateChatGroupJoinRequestResponse>
        }
    }
}

extension XContracts1.Chat.Conversations.JoinRequests: HTTP.Interface {}

extension XContracts1.Chat.Conversations.JoinRequests.Accept: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "join_requests"
        HTTP.Body.json(XContracts1.Chat.Conversations.JoinRequests.Request.Accept.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.Conversations.JoinRequests.Reply.AcceptHeaders>, HTTP.Reply.JSON<X.CreateChatGroupJoinRequestResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.Conversations.JoinRequests.Reply.AcceptHeaders.self), HTTP.Reply.JSON(X.CreateChatGroupJoinRequestResponse.coder)),
            or: X.Failure.refusal
        )
    }
}

extension XContracts1.Chat.Conversations.JoinRequests {
    public enum Request {}
}

extension XContracts1.Chat.Conversations.JoinRequests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Accept: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var actionSignatures: [X.CreateChatGroupJoinRequestActionSignatures]?

        public init(token: String, actionSignatures: [X.CreateChatGroupJoinRequestActionSignatures]? = nil) {
            self.token = token
            self.actionSignatures = actionSignatures
        }
    }
}

extension XContracts1.Chat.Conversations.JoinRequests {
    public enum Reply {}
}

extension XContracts1.Chat.Conversations.JoinRequests.Reply {
    public struct AcceptHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.Conversations.JoinRequests.Reply.AcceptHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.Conversations.JoinRequests.Reply.AcceptHeaders {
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
