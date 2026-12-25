public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension X.API.Chat.Conversations.Group {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Initialize: Initialize.Interface, Sendable {
        public protocol Interface {
            func create() async throws(X.Failure) -> X.InitializeChatGroupResponse
        }
    }
}

extension X.API.Chat.Conversations.Group.Initialize: HTTP.Interface {}

extension X.API.Chat.Conversations.Group.Initialize.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2/chat/conversations/group/initialize"
    }
}
