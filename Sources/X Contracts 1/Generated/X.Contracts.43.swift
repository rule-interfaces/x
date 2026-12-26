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
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            var remove: XContracts1.Chat.Conversations.Members.Remove { get }
            func add(
                id: String,
                _ request: XContracts1.Chat.Conversations.Members.Request.Add
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Members.Reply.AddHeaders, X.AddChatGroupMembersResponse>
        }
    }
}

extension XContracts1.Chat.Conversations.Members: HTTP.Interface {}

extension XContracts1.Chat.Conversations.Members.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "members"
        HTTP.Body.json(XContracts1.Chat.Conversations.Members.Request.Add.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.Conversations.Members.Reply.AddHeaders>, HTTP.Reply.JSON<X.AddChatGroupMembersResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.Conversations.Members.Reply.AddHeaders.self), HTTP.Reply.JSON(X.AddChatGroupMembersResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Chat.Conversations.Members {
    public enum Request {}
}

extension XContracts1.Chat.Conversations.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var userIds: [String]
        public var actionSignatures: [X.AddChatGroupMembersActionSignatures]?
        public var conversationKeyVersion: String?
        public var conversationParticipantKeys: [X.AddChatGroupMembersConversationParticipantKeys]?
        public var encryptedAvatarUrl: String?
        public var encryptedDescription: String?
        public var encryptedTitle: String?

        public init(
            userIds: [String],
            actionSignatures: [X.AddChatGroupMembersActionSignatures]? = nil,
            conversationKeyVersion: String? = nil,
            conversationParticipantKeys: [X.AddChatGroupMembersConversationParticipantKeys]? = nil,
            encryptedAvatarUrl: String? = nil,
            encryptedDescription: String? = nil,
            encryptedTitle: String? = nil
        ) {
            self.userIds = userIds
            self.actionSignatures = actionSignatures
            self.conversationKeyVersion = conversationKeyVersion
            self.conversationParticipantKeys = conversationParticipantKeys
            self.encryptedAvatarUrl = encryptedAvatarUrl
            self.encryptedDescription = encryptedDescription
            self.encryptedTitle = encryptedTitle
        }
    }
}

extension XContracts1.Chat.Conversations.Members {
    public enum Reply {}
}

extension XContracts1.Chat.Conversations.Members.Reply {
    public struct AddHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.Conversations.Members.Reply.AddHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.Conversations.Members.Reply.AddHeaders {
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
