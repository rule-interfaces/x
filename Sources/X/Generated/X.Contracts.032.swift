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

extension X.API.Chat.Conversations {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func get(
                id: String,
                _ query: X.API.Chat.Conversations.Events.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Events.Reply.GetHeaders, X.GetChatConversationEventsResponse>
        }
    }
}

extension X.API.Chat.Conversations.Events: HTTP.Interface {}

extension X.API.Chat.Conversations.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/chat/conversations"
        \.id
        "events"
        HTTP.Query.form(X.API.Chat.Conversations.Events.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Chat.Conversations.Events.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetChatConversationEventsResponse.Codec>>, X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Chat.Conversations.Events.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetChatConversationEventsResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Chat.Conversations.Events {
    public enum Request {}
}

extension X.API.Chat.Conversations.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var maxResults: Int64?
        public var paginationToken: String?
        @Named("chat_message_event.fields")
        public var chatMessageEventFields: X.Joined<X.API.Chat.Conversations.Events.Request.GetQuery.ChatMessageEventFields>?

        public init(maxResults: Int64? = nil, paginationToken: String? = nil, chatMessageEventFields: X.Joined<X.API.Chat.Conversations.Events.Request.GetQuery.ChatMessageEventFields>? = nil) {
            self.maxResults = maxResults
            self.paginationToken = paginationToken
            self.chatMessageEventFields = chatMessageEventFields
        }
    }
}

extension X.API.Chat.Conversations.Events {
    public enum Reply {}
}

extension X.API.Chat.Conversations.Events.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.Chat.Conversations.Events.Request.GetQuery {
    public enum ChatMessageEventFields: String, Hashable, Sendable, Form.Coded {
        case conversationId = "conversation_id"
        case conversationKeyVersion = "conversation_key_version"
        case conversationToken = "conversation_token"
        case createdAt = "created_at"
        case encodedEvent = "encoded_event"
        case id
        case isTrusted = "is_trusted"
        case messageEventSignature = "message_event_signature"
        case previousId = "previous_id"
        case senderId = "sender_id"
    }
}
