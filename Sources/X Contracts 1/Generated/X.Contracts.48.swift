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
    public struct PinnedMessages: PinnedMessages.Interface, Sendable {
        public protocol Interface {
            func get(
                id: String,
                _ query: XContracts1.Chat.Conversations.PinnedMessages.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.PinnedMessages.Reply.GetHeaders, X.GetChatConversationPinnedMessagesResponse>
        }
    }
}

extension XContracts1.Chat.Conversations.PinnedMessages: HTTP.Interface {}

extension XContracts1.Chat.Conversations.PinnedMessages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/chat/conversations"
        \.id
        "pinned_messages"
        HTTP.Query.form(XContracts1.Chat.Conversations.PinnedMessages.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.Conversations.PinnedMessages.Reply.GetHeaders>,
                HTTP.Reply.JSON<X.GetChatConversationPinnedMessagesResponse.Codec>
            >,
            X.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.Conversations.PinnedMessages.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetChatConversationPinnedMessagesResponse.coder)),
            or: X.Failure.refusal
        )
    }
}

extension XContracts1.Chat.Conversations.PinnedMessages {
    public enum Request {}
}

extension XContracts1.Chat.Conversations.PinnedMessages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var paginationToken: String?
        @Named("chat_pinned_message.fields")
        public var chatPinnedMessageFields: X.Joined<String>?

        public init(paginationToken: String? = nil, chatPinnedMessageFields: X.Joined<String>? = nil) {
            self.paginationToken = paginationToken
            self.chatPinnedMessageFields = chatPinnedMessageFields
        }
    }
}

extension XContracts1.Chat.Conversations.PinnedMessages {
    public enum Reply {}
}

extension XContracts1.Chat.Conversations.PinnedMessages.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.Conversations.PinnedMessages.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.Conversations.PinnedMessages.Reply.GetHeaders {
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
