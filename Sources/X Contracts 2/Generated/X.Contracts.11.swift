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

extension XContracts2.DmConversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct With: With.Interface, Sendable {
        public protocol Interface {
            var dmEvents: XContracts2.DmConversations.With.DmEvents { get }
            func messages(
                participantId: String,
                _ request: XContracts2.DmConversations.With.Request.Messages
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts2.DmConversations.With.Reply.MessagesHeaders, X.CreateDirectMessagesByParticipantIdResponse>
        }
    }
}

extension XContracts2.DmConversations.With: HTTP.Interface {}

extension XContracts2.DmConversations.With.Messages: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/dm_conversations/with"
        \.participantId
        "messages"
        HTTP.Body.json(XContracts2.DmConversations.With.Request.Messages.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts2.DmConversations.With.Reply.MessagesHeaders>, HTTP.Reply.JSON<X.CreateDirectMessagesByParticipantIdResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(XContracts2.DmConversations.With.Reply.MessagesHeaders.self), HTTP.Reply.JSON(X.CreateDirectMessagesByParticipantIdResponse.coder)),
            or: X.Failure.refusal
        )
    }
}

extension XContracts2.DmConversations.With {
    public enum Request {}
}

extension XContracts2.DmConversations.With.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var attachments: [X.CreateDirectMessagesByParticipantIdAttachments]?
        public var text: String?

        public init(attachments: [X.CreateDirectMessagesByParticipantIdAttachments]? = nil, text: String? = nil) {
            self.attachments = attachments
            self.text = text
        }
    }
}

extension XContracts2.DmConversations.With {
    public enum Reply {}
}

extension XContracts2.DmConversations.With.Reply {
    public struct MessagesHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts2.DmConversations.With.Reply.MessagesHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts2.DmConversations.With.Reply.MessagesHeaders {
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
