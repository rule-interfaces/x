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

extension XContracts1.Chat.Conversations.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Remove: Remove.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ request: XContracts1.Chat.Conversations.Members.Remove.Request.Create
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Members.Remove.Reply.CreateHeaders, X.RemoveChatGroupMembersResponse>
        }
    }
}

extension XContracts1.Chat.Conversations.Members.Remove: HTTP.Interface {}

extension XContracts1.Chat.Conversations.Members.Remove.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "members/remove"
        HTTP.Body.json(XContracts1.Chat.Conversations.Members.Remove.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.Conversations.Members.Remove.Reply.CreateHeaders>, HTTP.Reply.JSON<X.RemoveChatGroupMembersResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.Conversations.Members.Remove.Reply.CreateHeaders.self), HTTP.Reply.JSON(X.RemoveChatGroupMembersResponse.coder)),
            or: X.Failure.refusal
        )
    }
}

extension XContracts1.Chat.Conversations.Members.Remove {
    public enum Request {}
}

extension XContracts1.Chat.Conversations.Members.Remove.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userIds: [String]
        public var actionSignatures: [X.RemoveChatGroupMembersActionSignatures]?
        public var groupKeyRotationData: X.RemoveChatGroupMembersGroupKeyRotationData?

        public init(userIds: [String], actionSignatures: [X.RemoveChatGroupMembersActionSignatures]? = nil, groupKeyRotationData: X.RemoveChatGroupMembersGroupKeyRotationData? = nil) {
            self.userIds = userIds
            self.actionSignatures = actionSignatures
            self.groupKeyRotationData = groupKeyRotationData
        }
    }
}

extension XContracts1.Chat.Conversations.Members.Remove {
    public enum Reply {}
}

extension XContracts1.Chat.Conversations.Members.Remove.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.Conversations.Members.Remove.Reply.CreateHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.Conversations.Members.Remove.Reply.CreateHeaders {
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
