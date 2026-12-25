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

extension X.API.Chat.Conversations {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            var delete: X.API.Chat.Conversations.Messages.Delete { get }
            func send(
                id: String,
                _ request: X.API.Chat.Conversations.Messages.Request.Send
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Messages.Reply.SendHeaders, X.SendChatMessageResponse>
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

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Chat.Conversations.Messages.Reply.SendHeaders>, HTTP.Reply.JSON<X.SendChatMessageResponse.Codec>>, X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Chat.Conversations.Messages.Reply.SendHeaders.self), HTTP.Reply.JSON(X.SendChatMessageResponse.coder)), or: X.Failure.refusal)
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

extension X.API.Chat.Conversations.Messages {
    public enum Reply {}
}

extension X.API.Chat.Conversations.Messages.Reply {
    public struct SendHeaders: Hashable, Sendable, HTTP.Header.Record {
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
