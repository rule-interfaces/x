public import Byte
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension X.API.Chat {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Media: Media.Interface, Sendable {
        public protocol Interface {
            var upload: X.API.Chat.Media.Upload { get }
            func get(id: String, mediaHashKey: String) async throws(X.Failure) -> [Byte]
        }
    }
}

extension X.API.Chat.Media: HTTP.Interface {}

extension X.API.Chat.Media.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/chat/media"
        \.id
        \.mediaHashKey
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, X.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: X.Failure.refusal)
    }
}
