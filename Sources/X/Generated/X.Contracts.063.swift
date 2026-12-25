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

extension X.API.DmConversations {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct With: With.Interface, Sendable {
        public protocol Interface {
            var dmEvents: X.API.DmConversations.With.DmEvents { get }
            func messages(
                participantId: String,
                _ request: X.API.DmConversations.With.Request.Messages
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.DmConversations.With.Reply.MessagesHeaders, X.CreateDirectMessagesByParticipantIdResponse>
        }
    }
}

extension X.API.DmConversations.With: HTTP.Interface {}

extension X.API.DmConversations.With.Messages: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/dm_conversations/with"
        \.participantId
        "messages"
        HTTP.Body.json(X.API.DmConversations.With.Request.Messages.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.DmConversations.With.Reply.MessagesHeaders>, HTTP.Reply.JSON<X.CreateDirectMessagesByParticipantIdResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.DmConversations.With.Reply.MessagesHeaders.self), HTTP.Reply.JSON(X.CreateDirectMessagesByParticipantIdResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.DmConversations.With {
    public enum Request {}
}

extension X.API.DmConversations.With.Request {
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

extension X.API.DmConversations.With {
    public enum Reply {}
}

extension X.API.DmConversations.With.Reply {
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
