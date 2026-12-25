public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Chat.Conversations {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            var remove: X.API.Chat.Conversations.Members.Remove { get }
            func add(id: String, _ request: X.API.Chat.Conversations.Members.Request.Add) async throws(X.Failure) -> X.AddChatGroupMembersResponse
        }
    }
}

extension X.API.Chat.Conversations.Members: HTTP.Interface {}

extension X.API.Chat.Conversations.Members.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "members"
        HTTP.Body.json(X.API.Chat.Conversations.Members.Request.Add.self)
    }
}

extension X.API.Chat.Conversations.Members {
    public enum Request {}
}

extension X.API.Chat.Conversations.Members.Request {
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
