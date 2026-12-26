public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat.Conversations.Item {
    public struct JoinRequests: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Chat.Conversations.Item {
    public var joinRequests: X.Path.Chat.Conversations.Item.JoinRequests { .init(contract: contract, id: id) }
}

extension X.Path.Chat.Conversations.Item.JoinRequests {
    public func accept(token: String, actionSignatures: [X.CreateChatGroupJoinRequestActionSignatures]? = nil) async throws(X.Failure) -> X.CreateChatGroupJoinRequestResponse {
        try await self.contract.chat.conversations.joinRequests.accept(id: self.id, XContracts1.Chat.Conversations.JoinRequests.Request.Accept(token: token, actionSignatures: actionSignatures)).body
    }

    public func acceptReply(
        token: String,
        actionSignatures: [X.CreateChatGroupJoinRequestActionSignatures]? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.JoinRequests.Reply.AcceptHeaders, X.CreateChatGroupJoinRequestResponse> {
        try await self.contract.chat.conversations.joinRequests.accept(id: self.id, XContracts1.Chat.Conversations.JoinRequests.Request.Accept(token: token, actionSignatures: actionSignatures))
    }
}
