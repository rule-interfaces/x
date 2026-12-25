public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Chat.Conversations {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MessageTtl: MessageTtl.Interface, Sendable {
        public protocol Interface {
            var remove: X.API.Chat.Conversations.MessageTtl.Remove { get }
            func replace(id: String, _ request: X.API.Chat.Conversations.MessageTtl.Request.Replace) async throws(X.Failure) -> X.UpdateChatConversationMessageTtlResponse
        }
    }
}

extension X.API.Chat.Conversations.MessageTtl: HTTP.Interface {}

extension X.API.Chat.Conversations.MessageTtl.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "2/chat/conversations"
        \.id
        "message_ttl"
        HTTP.Body.json(X.API.Chat.Conversations.MessageTtl.Request.Replace.self)
    }
}

extension X.API.Chat.Conversations.MessageTtl {
    public enum Request {}
}

extension X.API.Chat.Conversations.MessageTtl.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var messageTtlMs: String
        public var actionSignatures: [X.UpdateChatConversationMessageTtlActionSignatures]?

        public init(messageTtlMs: String, actionSignatures: [X.UpdateChatConversationMessageTtlActionSignatures]? = nil) {
            self.messageTtlMs = messageTtlMs
            self.actionSignatures = actionSignatures
        }
    }
}
