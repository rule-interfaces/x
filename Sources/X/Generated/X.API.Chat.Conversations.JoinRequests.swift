public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Chat.Conversations {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct JoinRequests: JoinRequests.Interface, Sendable {
        public protocol Interface {
            var reject: X.API.Chat.Conversations.JoinRequests.Reject { get }
            func accept(id: String, _ request: X.API.Chat.Conversations.JoinRequests.Request.Accept) async throws(X.Failure) -> X.CreateChatGroupJoinRequestResponse
        }
    }
}

extension X.API.Chat.Conversations.JoinRequests: HTTP.Interface {}

extension X.API.Chat.Conversations.JoinRequests.Accept: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "join_requests"
        HTTP.Body.json(X.API.Chat.Conversations.JoinRequests.Request.Accept.self)
    }
}

extension X.API.Chat.Conversations.JoinRequests {
    public enum Request {}
}

extension X.API.Chat.Conversations.JoinRequests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Accept: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var actionSignatures: [X.CreateChatGroupJoinRequestActionSignatures]?

        public init(token: String, actionSignatures: [X.CreateChatGroupJoinRequestActionSignatures]? = nil) {
            self.token = token
            self.actionSignatures = actionSignatures
        }
    }
}
