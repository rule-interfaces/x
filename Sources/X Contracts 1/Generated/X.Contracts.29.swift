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
    public struct Group: Group.Interface, Sendable {
        public protocol Interface {
            var initialize: XContracts1.Chat.Conversations.Group.Initialize { get }
            func create(
                _ request: XContracts1.Chat.Conversations.Group.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Group.Reply.CreateHeaders, X.CreateChatConversationResponse>
        }
    }
}

extension XContracts1.Chat.Conversations.Group: HTTP.Interface {}

extension XContracts1.Chat.Conversations.Group.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations/group"
        HTTP.Body.json(XContracts1.Chat.Conversations.Group.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.Conversations.Group.Reply.CreateHeaders>, HTTP.Reply.JSON<X.CreateChatConversationResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.Conversations.Group.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.CreateChatConversationResponse.coder)), or: X.Failure.refusal)
    }
}

extension XContracts1.Chat.Conversations.Group {
    public enum Request {}
}

extension XContracts1.Chat.Conversations.Group.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var conversationId: String
        public var conversationKeyVersion: String
        public var conversationParticipantKeys: [X.CreateChatConversationConversationParticipantKeys]
        public var groupMembers: [String]
        public var actionSignatures: [X.CreateChatConversationActionSignatures]?
        public var base64EncodedKeyRotation: String?
        public var groupAdmins: [String]?
        public var groupAvatarUrl: String?
        public var groupDescription: String?
        public var groupName: String?
        public var ttlMsec: String?

        public init(
            conversationId: String,
            conversationKeyVersion: String,
            conversationParticipantKeys: [X.CreateChatConversationConversationParticipantKeys],
            groupMembers: [String],
            actionSignatures: [X.CreateChatConversationActionSignatures]? = nil,
            base64EncodedKeyRotation: String? = nil,
            groupAdmins: [String]? = nil,
            groupAvatarUrl: String? = nil,
            groupDescription: String? = nil,
            groupName: String? = nil,
            ttlMsec: String? = nil
        ) {
            self.conversationId = conversationId
            self.conversationKeyVersion = conversationKeyVersion
            self.conversationParticipantKeys = conversationParticipantKeys
            self.groupMembers = groupMembers
            self.actionSignatures = actionSignatures
            self.base64EncodedKeyRotation = base64EncodedKeyRotation
            self.groupAdmins = groupAdmins
            self.groupAvatarUrl = groupAvatarUrl
            self.groupDescription = groupDescription
            self.groupName = groupName
            self.ttlMsec = ttlMsec
        }
    }
}

extension XContracts1.Chat.Conversations.Group {
    public enum Reply {}
}

extension XContracts1.Chat.Conversations.Group.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.Conversations.Group.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.Conversations.Group.Reply.CreateHeaders {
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
