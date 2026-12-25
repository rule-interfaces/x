public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension X.API.DmConversations {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct With: With.Interface, Sendable {
        public protocol Interface {
            var dmEvents: X.API.DmConversations.With.DmEvents { get }
            func messages(participantId: String, _ request: X.API.DmConversations.With.Request.Messages) async throws(X.Failure) -> X.CreateDirectMessagesByParticipantIdResponse
        }
    }
}

extension X.API.DmConversations.With: HTTP.Interface {}

extension X.API.DmConversations.With.Messages: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/dm_conversations/with"
        \.participantId
        "messages"
        HTTP.Body.json(X.API.DmConversations.With.Request.Messages.self)
    }
}

extension X.API.DmConversations.With {
    public enum Request {}
}

extension X.API.DmConversations.With.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var attachments: [X.CreateDirectMessagesByParticipantIdAttachments]?
        public var text: String?

        public init(attachments: [X.CreateDirectMessagesByParticipantIdAttachments]? = nil, text: String? = nil) {
            self.attachments = attachments
            self.text = text
        }
    }
}
