public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DmConversations: DmConversations.Interface, Sendable {
        public protocol Interface {
            var media: X.API.DmConversations.Media { get }
            var with: X.API.DmConversations.With { get }
            var dmEvents: X.API.DmConversations.DmEvents { get }
            func create(_ request: X.API.DmConversations.Request.Create) async throws(X.Failure) -> X.CreateDirectMessagesConversationResponse
            func messages(dmConversationId: String, _ request: X.API.DmConversations.Request.Messages) async throws(X.Failure) -> X.CreateDirectMessagesByConversationIdResponse
        }
    }
}

extension X.API.DmConversations: HTTP.Interface {}

extension X.API.DmConversations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/dm_conversations"
        HTTP.Body.json(X.API.DmConversations.Request.Create.self)
    }
}

extension X.API.DmConversations.Messages: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/dm_conversations"
        \.dmConversationId
        "messages"
        HTTP.Body.json(X.API.DmConversations.Request.Messages.self)
    }
}

extension X.API.DmConversations {
    public enum Request {}
}

extension X.API.DmConversations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var conversationType: String
        public var message: X.CreateDirectMessagesConversationMessage
        public var participantIds: [String]

        public init(conversationType: String, message: X.CreateDirectMessagesConversationMessage, participantIds: [String]) {
            self.conversationType = conversationType
            self.message = message
            self.participantIds = participantIds
        }
    }

    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var attachments: [X.CreateDirectMessagesByConversationIdAttachments]?
        public var text: String?

        public init(attachments: [X.CreateDirectMessagesByConversationIdAttachments]? = nil, text: String? = nil) {
            self.attachments = attachments
            self.text = text
        }
    }
}
