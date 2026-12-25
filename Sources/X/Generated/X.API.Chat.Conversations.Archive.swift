public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.Chat.Conversations {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Archive: Archive.Interface, Sendable {
        public protocol Interface {
            func create(id: String, _ request: X.API.Chat.Conversations.Archive.Request.Create) async throws(X.Failure) -> X.ArchiveChatConversationResponse
            func delete(id: String, _ request: X.API.Chat.Conversations.Archive.Request.Delete) async throws(X.Failure) -> X.UnarchiveChatConversationLegacyResponse
        }
    }
}

extension X.API.Chat.Conversations.Archive: HTTP.Interface {}

extension X.API.Chat.Conversations.Archive.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations"
        \.id
        "archive"
        HTTP.Body.json(X.API.Chat.Conversations.Archive.Request.Create.self)
    }
}

extension X.API.Chat.Conversations.Archive.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2/chat/conversations"
        \.id
        "archive"
        HTTP.Body.json(X.API.Chat.Conversations.Archive.Request.Delete.self)
    }
}

extension X.API.Chat.Conversations.Archive {
    public enum Request {}
}

extension X.API.Chat.Conversations.Archive.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var actionSignatures: [X.ArchiveChatConversationActionSignatures]?

        public init(actionSignatures: [X.ArchiveChatConversationActionSignatures]? = nil) {
            self.actionSignatures = actionSignatures
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var actionSignatures: [X.UnarchiveChatConversationLegacyActionSignatures]?

        public init(actionSignatures: [X.UnarchiveChatConversationLegacyActionSignatures]? = nil) {
            self.actionSignatures = actionSignatures
        }
    }
}
