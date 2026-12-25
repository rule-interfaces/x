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
    public struct Archive: Archive.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ request: X.API.Chat.Conversations.Archive.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Archive.Reply.CreateHeaders, X.ArchiveChatConversationResponse>
            func delete(
                id: String,
                _ request: X.API.Chat.Conversations.Archive.Request.Delete
            ) async throws(X.Failure) -> HTTP.Reply.Message<X.API.Chat.Conversations.Archive.Reply.DeleteHeaders, X.UnarchiveChatConversationLegacyResponse>
        }
    }
}

extension X.API.Chat.Conversations.Archive: HTTP.Interface {}

extension X.API.Chat.Conversations.Archive.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "archive"
        HTTP.Body.json(X.API.Chat.Conversations.Archive.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Chat.Conversations.Archive.Reply.CreateHeaders>, HTTP.Reply.JSON<X.ArchiveChatConversationResponse.Codec>>, X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Chat.Conversations.Archive.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.ArchiveChatConversationResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Chat.Conversations.Archive.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/chat/conversations"
        \.id
        "archive"
        HTTP.Body.json(X.API.Chat.Conversations.Archive.Request.Delete.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, X.API.Chat.Conversations.Archive.Reply.DeleteHeaders>, HTTP.Reply.JSON<X.UnarchiveChatConversationLegacyResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(X.API.Chat.Conversations.Archive.Reply.DeleteHeaders.self), HTTP.Reply.JSON(X.UnarchiveChatConversationLegacyResponse.coder)), or: X.Failure.refusal)
    }
}

extension X.API.Chat.Conversations.Archive {
    public enum Request {}
}

extension X.API.Chat.Conversations.Archive.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var actionSignatures: [X.ArchiveChatConversationActionSignatures]?

        public init(actionSignatures: [X.ArchiveChatConversationActionSignatures]? = nil) {
            self.actionSignatures = actionSignatures
        }
    }
}

extension X.API.Chat.Conversations.Archive.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var actionSignatures: [X.UnarchiveChatConversationLegacyActionSignatures]?

        public init(actionSignatures: [X.UnarchiveChatConversationLegacyActionSignatures]? = nil) {
            self.actionSignatures = actionSignatures
        }
    }
}

extension X.API.Chat.Conversations.Archive {
    public enum Reply {}
}

extension X.API.Chat.Conversations.Archive.Reply {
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

extension X.API.Chat.Conversations.Archive.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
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
