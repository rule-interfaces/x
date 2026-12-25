import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension X.API.Chat.Conversations {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invites: Invites.Interface, Sendable {
        public protocol Interface {
            func get(id: String, token: String, _ query: X.API.Chat.Conversations.Invites.Request.GetQuery) async throws(X.Failure) -> X.GetChatGroupInviteResponse
        }
    }
}

extension X.API.Chat.Conversations.Invites: HTTP.Interface {}

extension X.API.Chat.Conversations.Invites.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/chat/conversations"
        \.id
        "invites"
        \.token
        HTTP.Query.form(X.API.Chat.Conversations.Invites.Request.GetQuery.self)
    }
}

extension X.API.Chat.Conversations.Invites {
    public enum Request {}
}

extension X.API.Chat.Conversations.Invites.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("chat_group_invite.fields")
        public var chatGroupInviteFields: X.Joined<X.API.Chat.Conversations.Invites.Request.GetQuery.ChatGroupInviteFields>?

        public init(chatGroupInviteFields: X.Joined<X.API.Chat.Conversations.Invites.Request.GetQuery.ChatGroupInviteFields>? = nil) {
            self.chatGroupInviteFields = chatGroupInviteFields
        }
    }
}

extension X.API.Chat.Conversations.Invites.Request.GetQuery {
    public enum ChatGroupInviteFields: String, Hashable, Sendable, Form.Coded {
        case conversationId = "conversation_id"
        case expiresAt = "expires_at"
        case groupAvatarUrl = "group_avatar_url"
        case groupName = "group_name"
        case inviteUrl = "invite_url"
        case joinState = "join_state"
        case memberCount = "member_count"
        case token
        case welcomeMessage = "welcome_message"
    }
}
