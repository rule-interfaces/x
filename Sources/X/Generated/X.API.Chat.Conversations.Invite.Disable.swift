public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Chat.Conversations.Invite {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Disable: Disable.Interface, Sendable {
        public protocol Interface {
            func create(id: String, _ request: X.API.Chat.Conversations.Invite.Disable.Request.Create) async throws(X.Failure) -> X.DisableChatGroupInviteResponse
        }
    }
}

extension X.API.Chat.Conversations.Invite.Disable: HTTP.Interface {}

extension X.API.Chat.Conversations.Invite.Disable.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "invite/disable"
        HTTP.Body.json(X.API.Chat.Conversations.Invite.Disable.Request.Create.self)
    }
}

extension X.API.Chat.Conversations.Invite.Disable {
    public enum Request {}
}

extension X.API.Chat.Conversations.Invite.Disable.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var actionSignatures: [X.DisableChatGroupInviteActionSignatures]?

        public init(actionSignatures: [X.DisableChatGroupInviteActionSignatures]? = nil) {
            self.actionSignatures = actionSignatures
        }
    }
}
