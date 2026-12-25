public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Chat.Conversations {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AdminSettings: AdminSettings.Interface, Sendable {
        public protocol Interface {
            func replace(id: String, _ request: X.API.Chat.Conversations.AdminSettings.Request.Replace) async throws(X.Failure) -> X.UpdateChatGroupAdminSettingsResponse
        }
    }
}

extension X.API.Chat.Conversations.AdminSettings: HTTP.Interface {}

extension X.API.Chat.Conversations.AdminSettings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/chat/conversations"
        \.id
        "admin_settings"
        HTTP.Body.json(X.API.Chat.Conversations.AdminSettings.Request.Replace.self)
    }
}

extension X.API.Chat.Conversations.AdminSettings {
    public enum Request {}
}

extension X.API.Chat.Conversations.AdminSettings.Request {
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
