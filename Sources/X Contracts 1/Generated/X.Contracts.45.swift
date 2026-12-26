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
    public struct MessageTtl: MessageTtl.Interface, Sendable {
        public protocol Interface {
            var remove: XContracts1.Chat.Conversations.MessageTtl.Remove { get }
            func replace(
                id: String,
                _ request: XContracts1.Chat.Conversations.MessageTtl.Request.Replace
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.MessageTtl.Reply.ReplaceHeaders, X.UpdateChatConversationMessageTtlResponse>
        }
    }
}

extension XContracts1.Chat.Conversations.MessageTtl: HTTP.Interface {}

extension XContracts1.Chat.Conversations.MessageTtl.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/chat/conversations"
        \.id
        "message_ttl"
        HTTP.Body.json(XContracts1.Chat.Conversations.MessageTtl.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.Conversations.MessageTtl.Reply.ReplaceHeaders>, HTTP.Reply.JSON<X.UpdateChatConversationMessageTtlResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.Conversations.MessageTtl.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(X.UpdateChatConversationMessageTtlResponse.coder)),
            or: X.Failure.refusal
        )
    }
}

extension XContracts1.Chat.Conversations.MessageTtl {
    public enum Request {}
}

extension XContracts1.Chat.Conversations.MessageTtl.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var messageTtlMs: String
        public var actionSignatures: [X.UpdateChatConversationMessageTtlActionSignatures]?

        public init(messageTtlMs: String, actionSignatures: [X.UpdateChatConversationMessageTtlActionSignatures]? = nil) {
            self.messageTtlMs = messageTtlMs
            self.actionSignatures = actionSignatures
        }
    }
}

extension XContracts1.Chat.Conversations.MessageTtl {
    public enum Reply {}
}

extension XContracts1.Chat.Conversations.MessageTtl.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.Conversations.MessageTtl.Reply.ReplaceHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.Conversations.MessageTtl.Reply.ReplaceHeaders {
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
