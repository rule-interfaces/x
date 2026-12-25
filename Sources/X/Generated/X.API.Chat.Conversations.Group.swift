public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Chat.Conversations {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Group: Group.Interface, Sendable {
        public protocol Interface {
            var initialize: X.API.Chat.Conversations.Group.Initialize { get }
            func create(_ request: X.API.Chat.Conversations.Group.Request.Create) async throws(X.Failure) -> X.CreateChatConversationResponse
        }
    }
}

extension X.API.Chat.Conversations.Group: HTTP.Interface {}

extension X.API.Chat.Conversations.Group.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations/group"
        HTTP.Body.json(X.API.Chat.Conversations.Group.Request.Create.self)
    }
}

extension X.API.Chat.Conversations.Group {
    public enum Request {}
}

extension X.API.Chat.Conversations.Group.Request {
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
