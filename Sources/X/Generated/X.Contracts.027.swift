public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Broadcasts.Chat.Mutes {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let userId: String
    }
}

extension X.Path.Broadcasts.Chat.Mutes {
    public func callAsFunction(_ userId: String) -> X.Path.Broadcasts.Chat.Mutes.Item { .init(contract: contract, userId: userId) }
}

extension X.Path.Broadcasts.Chat.Mutes.Item {
    public func delete(broadcastId: String? = nil, hostId: String? = nil) async throws(X.Failure) -> X.UnmuteChatUserResponse {
        try await self.contract.broadcasts.chat.mutes.delete(userId: self.userId, XContracts1.Broadcasts.Chat.Mutes.Request.DeleteUserIdQuery(broadcastId: broadcastId, hostId: hostId)).body
    }

    public func deleteReply(
        broadcastId: String? = nil,
        hostId: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Chat.Mutes.Reply.DeleteUserIdHeaders, X.UnmuteChatUserResponse> {
        try await self.contract.broadcasts.chat.mutes.delete(userId: self.userId, XContracts1.Broadcasts.Chat.Mutes.Request.DeleteUserIdQuery(broadcastId: broadcastId, hostId: hostId))
    }
}
