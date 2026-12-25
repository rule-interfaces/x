public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Chat.Conversations.MessageTtl {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Remove: Remove.Interface, Sendable {
        public protocol Interface {
            func create(id: String, _ request: X.API.Chat.Conversations.MessageTtl.Remove.Request.Create) async throws(X.Failure) -> X.DeleteChatConversationMessageTtlResponse
        }
    }
}

extension X.API.Chat.Conversations.MessageTtl.Remove: HTTP.Interface {}

extension X.API.Chat.Conversations.MessageTtl.Remove.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "message_ttl/remove"
        HTTP.Body.json(X.API.Chat.Conversations.MessageTtl.Remove.Request.Create.self)
    }
}

extension X.API.Chat.Conversations.MessageTtl.Remove {
    public enum Request {}
}

extension X.API.Chat.Conversations.MessageTtl.Remove.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var actionSignatures: [X.DeleteChatConversationMessageTtlActionSignatures]?

        public init(actionSignatures: [X.DeleteChatConversationMessageTtlActionSignatures]? = nil) {
            self.actionSignatures = actionSignatures
        }
    }
}
