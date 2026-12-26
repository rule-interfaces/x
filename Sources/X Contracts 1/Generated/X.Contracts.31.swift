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
    public struct AdminSettings: AdminSettings.Interface, Sendable {
        public protocol Interface {
            func replace(
                id: String,
                _ request: XContracts1.Chat.Conversations.AdminSettings.Request.Replace
            ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.AdminSettings.Reply.ReplaceHeaders, X.UpdateChatGroupAdminSettingsResponse>
        }
    }
}

extension XContracts1.Chat.Conversations.AdminSettings: HTTP.Interface {}

extension XContracts1.Chat.Conversations.AdminSettings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/chat/conversations"
        \.id
        "admin_settings"
        HTTP.Body.json(XContracts1.Chat.Conversations.AdminSettings.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, XContracts1.Chat.Conversations.AdminSettings.Reply.ReplaceHeaders>, HTTP.Reply.JSON<X.UpdateChatGroupAdminSettingsResponse.Codec>>,
            X.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(XContracts1.Chat.Conversations.AdminSettings.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(X.UpdateChatGroupAdminSettingsResponse.coder)),
            or: X.Failure.refusal
        )
    }
}

extension XContracts1.Chat.Conversations.AdminSettings {
    public enum Request {}
}

extension XContracts1.Chat.Conversations.AdminSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var actionSignatures: [X.UpdateChatGroupAdminSettingsActionSignatures]?
        public var addMember: Bool?
        public var blockScreenCapture: Bool?
        public var editGroupInfo: Bool?
        public var editMessageTtl: Bool?
        public var sendMessage: Bool?
        public var startCall: Bool?

        public init(
            actionSignatures: [X.UpdateChatGroupAdminSettingsActionSignatures]? = nil,
            addMember: Bool? = nil,
            blockScreenCapture: Bool? = nil,
            editGroupInfo: Bool? = nil,
            editMessageTtl: Bool? = nil,
            sendMessage: Bool? = nil,
            startCall: Bool? = nil
        ) {
            self.actionSignatures = actionSignatures
            self.addMember = addMember
            self.blockScreenCapture = blockScreenCapture
            self.editGroupInfo = editGroupInfo
            self.editMessageTtl = editMessageTtl
            self.sendMessage = sendMessage
            self.startCall = startCall
        }
    }
}

extension XContracts1.Chat.Conversations.AdminSettings {
    public enum Reply {}
}

extension XContracts1.Chat.Conversations.AdminSettings.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var xRequestId: String?

        public init(apiVersion: String? = nil, xRequestId: String? = nil) {
            self.apiVersion = apiVersion
            self.xRequestId = xRequestId
        }
    }
}

extension XContracts1.Chat.Conversations.AdminSettings.Reply.ReplaceHeaders {
    public static var names: [String] { ["api-version", "x-request-id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(apiVersion: values.apiVersion, xRequestId: values.xRequestId)
    }

    public var values: Values { .init(apiVersion: apiVersion, xRequestId: xRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension XContracts1.Chat.Conversations.AdminSettings.Reply.ReplaceHeaders {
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
