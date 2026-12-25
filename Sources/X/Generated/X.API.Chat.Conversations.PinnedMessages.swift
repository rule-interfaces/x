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
    public struct PinnedMessages: PinnedMessages.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: X.API.Chat.Conversations.PinnedMessages.Request.GetQuery) async throws(X.Failure) -> X.GetChatConversationPinnedMessagesResponse
        }
    }
}

extension X.API.Chat.Conversations.PinnedMessages: HTTP.Interface {}

extension X.API.Chat.Conversations.PinnedMessages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/chat/conversations"
        \.id
        "pinned_messages"
        HTTP.Query.form(X.API.Chat.Conversations.PinnedMessages.Request.GetQuery.self)
    }
}

extension X.API.Chat.Conversations.PinnedMessages {
    public enum Request {}
}

extension X.API.Chat.Conversations.PinnedMessages.Request {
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
