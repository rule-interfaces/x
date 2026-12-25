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

extension X.API.Chat {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MessageRequests: MessageRequests.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: X.API.Chat.MessageRequests.Request.GetQueryQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.MessageRequests.Reply.GetQueryHeaders, X.GetChatMessageRequestsResponse>
            func get(
                id: String,
                _ query: X.API.Chat.MessageRequests.Request.GetIdQuery
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.MessageRequests.Reply.GetIdHeaders, X.GetChatMessageRequestResponse>
            func accept(id: String) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.MessageRequests.Reply.AcceptHeaders, X.AcceptChatMessageRequestResponse>
        }
    }
}

extension X.API.Chat.MessageRequests: HTTP.Interface {}

extension X.API.Chat.MessageRequests.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/chat/message_requests"
        HTTP.Query.form(X.API.Chat.MessageRequests.Request.GetQueryQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Chat.MessageRequests.Reply.GetQueryHeaders>, HTTP.Reply.JSON<X.GetChatMessageRequestsResponse.Codec>>, X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Chat.MessageRequests.Reply.GetQueryHeaders.self), HTTP.Reply.JSON(X.GetChatMessageRequestsResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Chat.MessageRequests.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/chat/message_requests"
        \.id
        HTTP.Query.form(X.API.Chat.MessageRequests.Request.GetIdQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Chat.MessageRequests.Reply.GetIdHeaders>, HTTP.Reply.JSON<X.GetChatMessageRequestResponse.Codec>>, X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Chat.MessageRequests.Reply.GetIdHeaders.self), HTTP.Reply.JSON(X.GetChatMessageRequestResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Chat.MessageRequests.Accept: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/message_requests"
        \.id
        "accept"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Chat.MessageRequests.Reply.AcceptHeaders>, HTTP.Reply.JSON<X.AcceptChatMessageRequestResponse.Codec>>, X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Chat.MessageRequests.Reply.AcceptHeaders.self), HTTP.Reply.JSON(X.AcceptChatMessageRequestResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Chat.MessageRequests {
    public enum Request {}
}

extension X.API.Chat.MessageRequests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var inboxType: X.API.Chat.MessageRequests.Request.GetQueryQuery.InboxType?
        public var maxResults: Int64?
        public var paginationToken: String?
        @Named("chat_message_request.fields")
        public var chatMessageRequestFields: X.Joined<X.API.Chat.MessageRequests.Request.GetQueryQuery.ChatMessageRequestFields>?

        public init(
            inboxType: X.API.Chat.MessageRequests.Request.GetQueryQuery.InboxType? = nil,
            maxResults: Int64? = nil,
            paginationToken: String? = nil,
            chatMessageRequestFields: X.Joined<X.API.Chat.MessageRequests.Request.GetQueryQuery.ChatMessageRequestFields>? = nil
        ) {
            self.inboxType = inboxType
            self.maxResults = maxResults
            self.paginationToken = paginationToken
            self.chatMessageRequestFields = chatMessageRequestFields
        }
    }
}

extension X.API.Chat.MessageRequests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        @Named("chat_message_request_detail.fields")
        public var chatMessageRequestDetailFields: X.Joined<X.API.Chat.MessageRequests.Request.GetIdQuery.ChatMessageRequestDetailFields>?

        public init(chatMessageRequestDetailFields: X.Joined<X.API.Chat.MessageRequests.Request.GetIdQuery.ChatMessageRequestDetailFields>? = nil) {
            self.chatMessageRequestDetailFields = chatMessageRequestDetailFields
        }
    }
}

extension X.API.Chat.MessageRequests {
    public enum Reply {}
}

extension X.API.Chat.MessageRequests.Reply {
    public struct GetQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.Chat.MessageRequests.Reply {
    public struct GetIdHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.Chat.MessageRequests.Reply {
    public struct AcceptHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension X.API.Chat.MessageRequests.Request.GetQueryQuery {
    public enum InboxType: String, Hashable, Sendable, Form.Coded {
        case youMayKnow = "you_may_know"
        case lowQuality = "low_quality"
    }
}

extension X.API.Chat.MessageRequests.Request.GetQueryQuery {
    public enum ChatMessageRequestFields: String, Hashable, Sendable, Form.Coded {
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

extension X.API.Chat.MessageRequests.Request.GetIdQuery {
    public enum ChatMessageRequestDetailFields: String, Hashable, Sendable, Form.Coded {
        case conversationId = "conversation_id"
        case conversationKeyEvents = "conversation_key_events"
        case hasMoreEvents = "has_more_events"
        case messageEvents = "message_events"
        case messageRequestState = "message_request_state"
        case participantId = "participant_id"
    }
}
