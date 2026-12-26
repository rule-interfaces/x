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

extension XContracts1.Chat.Conversations.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ request: XContracts1.Chat.Conversations.Messages.Delete.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Messages.Delete.Reply.CreateHeaders, X.DeleteChatMessagesResponse>
        }
    }
}

extension XContracts1.Chat.Conversations.Messages.Delete: HTTP.Interface {}

extension XContracts1.Chat.Conversations.Messages.Delete.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "messages/delete"
        HTTP.Body.json(XContracts1.Chat.Conversations.Messages.Delete.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.Conversations.Messages.Delete.Reply.CreateHeaders>, HTTP.Reply.JSON<X.DeleteChatMessagesResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.Conversations.Messages.Delete.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.DeleteChatMessagesResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Chat.Conversations.Messages.Delete {
    public enum Request {}
}

extension XContracts1.Chat.Conversations.Messages.Delete.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var actionSignatures: [X.DeleteChatMessagesActionSignatures]
        public var deleteMessageAction: XContracts1.Chat.Conversations.Messages.Delete.Request.Create.DeleteMessageAction
        public var sequenceIds: [String]
        public var mediaHashKeys: [String]?

        public init(
            actionSignatures: [X.DeleteChatMessagesActionSignatures],
            deleteMessageAction: XContracts1.Chat.Conversations.Messages.Delete.Request.Create.DeleteMessageAction,
            sequenceIds: [String],
            mediaHashKeys: [String]? = nil
        ) {
            self.actionSignatures = actionSignatures
            self.deleteMessageAction = deleteMessageAction
            self.sequenceIds = sequenceIds
            self.mediaHashKeys = mediaHashKeys
        }
    }
}

extension XContracts1.Chat.Conversations.Messages.Delete {
    public enum Reply {}
}

extension XContracts1.Chat.Conversations.Messages.Delete.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.Conversations.Messages.Delete.Request.Create.DeleteMessageAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delete_for_all": .deleteForAll
            case "delete_for_self": .deleteForSelf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deleteForAll: "delete_for_all"
        case .deleteForSelf: "delete_for_self"
        case .other(let value): value
        }
    }
}

extension XContracts1.Chat.Conversations.Messages.Delete.Request.Create {
    public enum DeleteMessageAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deleteForAll
        case deleteForSelf
        case other(String)
    }
}

extension XContracts1.Chat.Conversations.Messages.Delete.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.Conversations.Messages.Delete.Reply.CreateHeaders {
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
