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
public import X_Types
public import X_Types_1

extension XContracts1.Chat {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MessageRequests: MessageRequests.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: XContracts1.Chat.MessageRequests.Request.GetQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.MessageRequests.Reply.GetQueryHeaders, X.GetChatMessageRequestsResponse>
            func get(
                id: String,
                _ query: XContracts1.Chat.MessageRequests.Request.GetIdQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.MessageRequests.Reply.GetIdHeaders, X.GetChatMessageRequestResponse>
            func accept(id: String) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.MessageRequests.Reply.AcceptHeaders, X.AcceptChatMessageRequestResponse>
        }
    }
}

extension XContracts1.Chat.MessageRequests: HTTP.Interface {}

extension XContracts1.Chat.MessageRequests.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/chat/message_requests"
        HTTP.Query.form(XContracts1.Chat.MessageRequests.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.MessageRequests.Reply.GetQueryHeaders>, HTTP.Reply.JSON<X.GetChatMessageRequestsResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.MessageRequests.Reply.GetQueryHeaders.self), HTTP.Reply.JSON(X.GetChatMessageRequestsResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Chat.MessageRequests.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/chat/message_requests"
        \.id
        HTTP.Query.form(XContracts1.Chat.MessageRequests.Request.GetIdQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.MessageRequests.Reply.GetIdHeaders>, HTTP.Reply.JSON<X.GetChatMessageRequestResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.MessageRequests.Reply.GetIdHeaders.self), HTTP.Reply.JSON(X.GetChatMessageRequestResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Chat.MessageRequests.Accept: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/message_requests"
        \.id
        "accept"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.MessageRequests.Reply.AcceptHeaders>, HTTP.Reply.JSON<X.AcceptChatMessageRequestResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.MessageRequests.Reply.AcceptHeaders.self), HTTP.Reply.JSON(X.AcceptChatMessageRequestResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Chat.MessageRequests {
    public enum Request {}
}

extension XContracts1.Chat.MessageRequests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var inboxType: XContracts1.Chat.MessageRequests.Request.GetQuery.InboxType?
        public var maxResults: Int32?
        public var paginationToken: String?
        @Named("chat_message_request.fields")
        public var chatMessageRequestFields: X.Joined<XContracts1.Chat.MessageRequests.Request.GetQuery.ChatMessageRequestFields>?

        public init(
            inboxType: XContracts1.Chat.MessageRequests.Request.GetQuery.InboxType? = nil,
            maxResults: Int32? = nil,
            paginationToken: String? = nil,
            chatMessageRequestFields: X.Joined<XContracts1.Chat.MessageRequests.Request.GetQuery.ChatMessageRequestFields>? = nil
        ) {
            self.inboxType = inboxType
            self.maxResults = maxResults
            self.paginationToken = paginationToken
            self.chatMessageRequestFields = chatMessageRequestFields
        }
    }
}

extension XContracts1.Chat.MessageRequests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        @Named("chat_message_request_detail.fields")
        public var chatMessageRequestDetailFields: X.Joined<XContracts1.Chat.MessageRequests.Request.GetIdQuery.ChatMessageRequestDetailFields>?

        public init(chatMessageRequestDetailFields: X.Joined<XContracts1.Chat.MessageRequests.Request.GetIdQuery.ChatMessageRequestDetailFields>? = nil) {
            self.chatMessageRequestDetailFields = chatMessageRequestDetailFields
        }
    }
}

extension XContracts1.Chat.MessageRequests {
    public enum Reply {}
}

extension XContracts1.Chat.MessageRequests.Reply {
    public struct GetQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.MessageRequests.Reply {
    public struct GetIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.MessageRequests.Reply {
    public struct AcceptHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.MessageRequests.Request.GetQuery.InboxType {
    public var description: String { rawValue }
}

extension XContracts1.Chat.MessageRequests.Request.GetQuery.ChatMessageRequestFields {
    public var description: String { rawValue }
}

extension XContracts1.Chat.MessageRequests.Request.GetQuery {
    public enum InboxType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case youMayKnow = "you_may_know"
        case lowQuality = "low_quality"
    }
}

extension XContracts1.Chat.MessageRequests.Request.GetQuery {
    public enum ChatMessageRequestFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case conversationId = "conversation_id"
        case conversationKeyEvents = "conversation_key_events"
        case encodedMessageCreateEvent = "encoded_message_create_event"
        case hasMoreEvents = "has_more_events"
        case messageEvents = "message_events"
        case senderId = "sender_id"
        case senderRecentlyModifiedProfile = "sender_recently_modified_profile"
        case socialProofUserIds = "social_proof_user_ids"
    }
}

extension XContracts1.Chat.MessageRequests.Reply.GetQueryHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.MessageRequests.Reply.GetQueryHeaders {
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

extension XContracts1.Chat.MessageRequests.Request.GetIdQuery.ChatMessageRequestDetailFields {
    public var description: String { rawValue }
}

extension XContracts1.Chat.MessageRequests.Request.GetIdQuery {
    public enum ChatMessageRequestDetailFields: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case conversationId = "conversation_id"
        case conversationKeyEvents = "conversation_key_events"
        case hasMoreEvents = "has_more_events"
        case messageEvents = "message_events"
        case messageRequestState = "message_request_state"
        case participantId = "participant_id"
    }
}

extension XContracts1.Chat.MessageRequests.Reply.GetIdHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.MessageRequests.Reply.GetIdHeaders {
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

extension XContracts1.Chat.MessageRequests.Reply.AcceptHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.MessageRequests.Reply.AcceptHeaders {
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
