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

extension XContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DmConversations: DmConversations.Interface, Sendable {
        public protocol Interface {
            var media: XContracts2.DmConversations.Media { get }
            var with: XContracts2.DmConversations.With { get }
            var dmEvents: XContracts2.DmConversations.DmEvents { get }
            func create(
                _ request: XContracts2.DmConversations.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.DmConversations.Reply.CreateHeaders, X.CreateDirectMessagesConversationResponse>
            func messages(
                dmConversationId: String,
                _ request: XContracts2.DmConversations.Request.Messages
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.DmConversations.Reply.MessagesHeaders, X.CreateDirectMessagesByConversationIdResponse>
        }
    }
}

extension XContracts2.DmConversations: HTTP.Interface {}

extension XContracts2.DmConversations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/dm_conversations"
        HTTP.Body.json(XContracts2.DmConversations.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.DmConversations.Reply.CreateHeaders>, HTTP.Reply.JSON<X.CreateDirectMessagesConversationResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.DmConversations.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.CreateDirectMessagesConversationResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.DmConversations.Messages: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/dm_conversations"
        \.dmConversationId
        "messages"
        HTTP.Body.json(XContracts2.DmConversations.Request.Messages.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.DmConversations.Reply.MessagesHeaders>, HTTP.Reply.JSON<X.CreateDirectMessagesByConversationIdResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.DmConversations.Reply.MessagesHeaders.self), HTTP.Reply.JSON(X.CreateDirectMessagesByConversationIdResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts2.DmConversations {
    public enum Request {}
}

extension XContracts2.DmConversations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let conversationType: XContracts2.DmConversations.Request.Create.ConversationType
        public var message: X.CreateDirectMessagesConversationMessage
        public var participantIds: [String]

        public init(message: X.CreateDirectMessagesConversationMessage, participantIds: [String]) {
            self.message = message
            self.participantIds = participantIds
            self.conversationType = .group
        }

        private init(conversationType: XContracts2.DmConversations.Request.Create.ConversationType, message: X.CreateDirectMessagesConversationMessage, participantIds: [String]) {
            self.conversationType = conversationType
            self.message = message
            self.participantIds = participantIds
        }
    }
}

extension XContracts2.DmConversations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var attachments: [X.CreateDirectMessagesByConversationIdAttachments]?
        public var text: String?

        public init(attachments: [X.CreateDirectMessagesByConversationIdAttachments]? = nil, text: String? = nil) {
            self.attachments = attachments
            self.text = text
        }
    }
}

extension XContracts2.DmConversations {
    public enum Reply {}
}

extension XContracts2.DmConversations.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.DmConversations.Reply {
    public struct MessagesHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.DmConversations.Request.Create.ConversationType {
    public var description: String { rawValue }
}

extension XContracts2.DmConversations.Request.Create {
    public enum ConversationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case group = "Group"
    }
}

extension XContracts2.DmConversations.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.DmConversations.Reply.CreateHeaders {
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

extension XContracts2.DmConversations.Reply.MessagesHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.DmConversations.Reply.MessagesHeaders {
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
