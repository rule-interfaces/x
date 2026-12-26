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
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            func get(
                id: String,
                _ query: XContracts1.Chat.Conversations.Keys.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Keys.Reply.GetHeaders, X.GetChatConversationKeysResponse>
            func create(
                id: String,
                _ request: XContracts1.Chat.Conversations.Keys.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Keys.Reply.CreateHeaders, X.AddConversationKeysResponse>
        }
    }
}

extension XContracts1.Chat.Conversations.Keys: HTTP.Interface {}

extension XContracts1.Chat.Conversations.Keys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/chat/conversations"
        \.id
        "keys"
        HTTP.Query.form(XContracts1.Chat.Conversations.Keys.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.Conversations.Keys.Reply.GetHeaders>, HTTP.Reply.JSON<X.GetChatConversationKeysResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.Conversations.Keys.Reply.GetHeaders.self), HTTP.Reply.JSON(X.GetChatConversationKeysResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Chat.Conversations.Keys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "keys"
        HTTP.Body.json(XContracts1.Chat.Conversations.Keys.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.Conversations.Keys.Reply.CreateHeaders>, HTTP.Reply.JSON<X.AddConversationKeysResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.Conversations.Keys.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.AddConversationKeysResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Chat.Conversations.Keys {
    public enum Request {}
}

extension XContracts1.Chat.Conversations.Keys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var keyVersions: X.Joined<String>?
        @Named("chat_conversation_key.fields")
        public var chatConversationKeyFields: X.Joined<XContracts1.Chat.Conversations.Keys.Request.GetQuery.ChatConversationKeyFields>?

        public init(keyVersions: X.Joined<String>? = nil, chatConversationKeyFields: X.Joined<XContracts1.Chat.Conversations.Keys.Request.GetQuery.ChatConversationKeyFields>? = nil) {
            self.keyVersions = keyVersions
            self.chatConversationKeyFields = chatConversationKeyFields
        }
    }
}

extension XContracts1.Chat.Conversations.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var conversationKeyVersion: String
        public var conversationParticipantKeys: [X.AddConversationKeysConversationParticipantKeys]
        public var actionSignatures: [X.AddConversationKeysActionSignatures]?
        public var base64EncodedKeyRotation: String?
        public var connectedAppConversationKeys: [X.AddConversationKeysConnectedAppConversationKeys]?

        public init(
            conversationKeyVersion: String,
            conversationParticipantKeys: [X.AddConversationKeysConversationParticipantKeys],
            actionSignatures: [X.AddConversationKeysActionSignatures]? = nil,
            base64EncodedKeyRotation: String? = nil,
            connectedAppConversationKeys: [X.AddConversationKeysConnectedAppConversationKeys]? = nil
        ) {
            self.conversationKeyVersion = conversationKeyVersion
            self.conversationParticipantKeys = conversationParticipantKeys
            self.actionSignatures = actionSignatures
            self.base64EncodedKeyRotation = base64EncodedKeyRotation
            self.connectedAppConversationKeys = connectedAppConversationKeys
        }
    }
}

extension XContracts1.Chat.Conversations.Keys {
    public enum Reply {}
}

extension XContracts1.Chat.Conversations.Keys.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.Conversations.Keys.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.Conversations.Keys.Request.GetQuery.ChatConversationKeyFields {
    public var description: String { rawValue }
}

extension XContracts1.Chat.Conversations.Keys.Request.GetQuery {
    public enum ChatConversationKeyFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case conversationId = "conversation_id"
        case encodedEvent = "encoded_event"
        case keyVersion = "key_version"
    }
}

extension XContracts1.Chat.Conversations.Keys.Reply.GetHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.Conversations.Keys.Reply.GetHeaders {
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

extension XContracts1.Chat.Conversations.Keys.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.Conversations.Keys.Reply.CreateHeaders {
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
