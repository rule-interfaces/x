public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Chat.Conversations.JoinRequests {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reject: Reject.Interface, Sendable {
        public protocol Interface {
            func create(id: String, _ request: X.API.Chat.Conversations.JoinRequests.Reject.Request.Create) async throws(X.Failure) -> X.RejectChatGroupJoinRequestsResponse
        }
    }
}

extension X.API.Chat.Conversations.JoinRequests.Reject: HTTP.Interface {}

extension X.API.Chat.Conversations.JoinRequests.Reject.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "join_requests/reject"
        HTTP.Body.json(X.API.Chat.Conversations.JoinRequests.Reject.Request.Create.self)
    }
}

extension X.API.Chat.Conversations.JoinRequests.Reject {
    public enum Request {}
}

extension X.API.Chat.Conversations.JoinRequests.Reject.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userIds: [String]
        public var actionSignatures: [X.RejectChatGroupJoinRequestsActionSignatures]?

        public init(userIds: [String], actionSignatures: [X.RejectChatGroupJoinRequestsActionSignatures]? = nil) {
            self.userIds = userIds
            self.actionSignatures = actionSignatures
        }
    }
}
