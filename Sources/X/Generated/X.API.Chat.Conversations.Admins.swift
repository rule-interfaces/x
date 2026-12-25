public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Chat.Conversations {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Admins: Admins.Interface, Sendable {
        public protocol Interface {
            var remove: X.API.Chat.Conversations.Admins.Remove { get }
            func add(id: String, _ request: X.API.Chat.Conversations.Admins.Request.Add) async throws(X.Failure) -> X.AddChatGroupAdminsResponse
        }
    }
}

extension X.API.Chat.Conversations.Admins: HTTP.Interface {}

extension X.API.Chat.Conversations.Admins.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "admins"
        HTTP.Body.json(X.API.Chat.Conversations.Admins.Request.Add.self)
    }
}

extension X.API.Chat.Conversations.Admins {
    public enum Request {}
}

extension X.API.Chat.Conversations.Admins.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var userIds: [String]
        public var actionSignatures: [X.AddChatGroupAdminsActionSignatures]?

        public init(userIds: [String], actionSignatures: [X.AddChatGroupAdminsActionSignatures]? = nil) {
            self.userIds = userIds
            self.actionSignatures = actionSignatures
        }
    }
}
