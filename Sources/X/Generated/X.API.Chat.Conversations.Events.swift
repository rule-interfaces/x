import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension X.API.Chat.Conversations {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: X.API.Chat.Conversations.Events.Request.GetQuery) async throws(X.Failure) -> X.GetChatConversationEventsResponse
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
