public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Chat.Conversations {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            var delete: X.API.Chat.Conversations.Messages.Delete { get }
            func send(id: String, _ request: X.API.Chat.Conversations.Messages.Request.Send) async throws(X.Failure) -> X.SendChatMessageResponse
        }
    }
}

extension X.API.Chat.Conversations.Messages: HTTP.Interface {}

extension X.API.Chat.Conversations.Messages.Send: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "messages"
        HTTP.Body.json(X.API.Chat.Conversations.Messages.Request.Send.self)
    }
}

extension X.API.Chat.Conversations.Messages {
    public enum Request {}
}

extension X.API.Chat.Conversations.Messages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Send: Hashable, Sendable, JSON.Coded {
        public var messageId: String
        public var content: X.SendChatMessageContent?
        public var conversationToken: String?
        public var encodedMessageCreateEvent: String?
        public var encodedMessageEventSignature: String?
        public var xdkVersion: String?

        public init(
            messageId: String,
            content: X.SendChatMessageContent? = nil,
            conversationToken: String? = nil,
            encodedMessageCreateEvent: String? = nil,
            encodedMessageEventSignature: String? = nil,
            xdkVersion: String? = nil
        ) {
            self.messageId = messageId
            self.content = content
            self.conversationToken = conversationToken
            self.encodedMessageCreateEvent = encodedMessageCreateEvent
            self.encodedMessageEventSignature = encodedMessageEventSignature
            self.xdkVersion = xdkVersion
        }
    }
}
