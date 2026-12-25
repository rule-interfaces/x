public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Chat.Conversations.Members {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Remove: Remove.Interface, Sendable {
        public protocol Interface {
            func create(id: String, _ request: X.API.Chat.Conversations.Members.Remove.Request.Create) async throws(X.Failure) -> X.RemoveChatGroupMembersResponse
        }
    }
}

extension X.API.Chat.Conversations.Members.Remove: HTTP.Interface {}

extension X.API.Chat.Conversations.Members.Remove.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "members/remove"
        HTTP.Body.json(X.API.Chat.Conversations.Members.Remove.Request.Create.self)
    }
}

extension X.API.Chat.Conversations.Members.Remove {
    public enum Request {}
}

extension X.API.Chat.Conversations.Members.Remove.Request {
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
