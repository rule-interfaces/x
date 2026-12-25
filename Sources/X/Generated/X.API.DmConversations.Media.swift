public import Byte
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension X.API.DmConversations {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Media: Media.Interface, Sendable {
        public protocol Interface {
            func get(dmId: String, mediaId: String, resourceId: String) async throws(X.Failure) -> [Byte]
        }
    }
}

extension X.API.DmConversations.Media: HTTP.Interface {}

extension X.API.DmConversations.Media.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/dm_conversations/media"
        \.dmId
        \.mediaId
        \.resourceId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, X.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: X.Failure.refusal)
    }
}
