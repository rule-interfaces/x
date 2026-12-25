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

extension X.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DmConversations: DmConversations.Interface, Sendable {
        public protocol Interface {
            var media: X.API.DmConversations.Media { get }
            var with: X.API.DmConversations.With { get }
            var dmEvents: X.API.DmConversations.DmEvents { get }
            func create(
                _ request: X.API.DmConversations.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.DmConversations.Reply.CreateHeaders, X.CreateDirectMessagesConversationResponse>
            func messages(
                dmConversationId: String,
                _ request: X.API.DmConversations.Request.Messages
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.DmConversations.Reply.MessagesHeaders, X.CreateDirectMessagesByConversationIdResponse>
        }
    }
}

extension X.API.DmConversations: HTTP.Interface {}

extension X.API.DmConversations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/dm_conversations"
        HTTP.Body.json(X.API.DmConversations.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.DmConversations.Reply.CreateHeaders>, HTTP.Reply.JSON<X.CreateDirectMessagesConversationResponse.Codec>>, X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.DmConversations.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.CreateDirectMessagesConversationResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.DmConversations.Messages: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/dm_conversations"
        \.dmConversationId
        "messages"
        HTTP.Body.json(X.API.DmConversations.Request.Messages.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.DmConversations.Reply.MessagesHeaders>, HTTP.Reply.JSON<X.CreateDirectMessagesByConversationIdResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.DmConversations.Reply.MessagesHeaders.self), HTTP.Reply.JSON(X.CreateDirectMessagesByConversationIdResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.DmConversations {
    public enum Request {}
}

extension X.API.DmConversations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let conversationType: X.API.DmConversations.Request.Create.ConversationType
        public var message: X.CreateDirectMessagesConversationMessage
        public var participantIds: [String]

        public init(message: X.CreateDirectMessagesConversationMessage, participantIds: [String]) {
            self.message = message
            self.participantIds = participantIds
            self.conversationType = .group
        }

        private init(conversationType: X.API.DmConversations.Request.Create.ConversationType, message: X.CreateDirectMessagesConversationMessage, participantIds: [String]) {
            self.conversationType = conversationType
            self.message = message
            self.participantIds = participantIds
        }
    }
}

extension X.API.DmConversations.Request {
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

extension X.API.DmConversations {
    public enum Reply {}
}

extension X.API.DmConversations.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.DmConversations.Reply {
    public struct MessagesHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.DmConversations.Request.Create {
    public enum ConversationType: String, Hashable, Sendable, JSON.Coded {
        case group = "Group"
    }
}
