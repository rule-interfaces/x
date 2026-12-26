public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Broadcasts.Item.Chat {
    public struct User: Sendable {
        package let contract: XContracts.API
        package let id: String
        package let userId: String
    }
}

extension X.Path.Broadcasts.Item.Chat {
    public func user(_ userId: String) -> X.Path.Broadcasts.Item.Chat.User { .init(contract: contract, id: id, userId: userId) }
}

extension X.Path.Broadcasts.Item.Chat.User {
    public func delete() async throws(X.Failure) -> X.UnmuteBroadcastChatUserResponse { try await self.contract.broadcasts.chat.mutes.delete(id: self.id, userId: self.userId).body }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Chat.Mutes.Reply.DeleteIdHeaders, X.UnmuteBroadcastChatUserResponse> {
        try await self.contract.broadcasts.chat.mutes.delete(id: self.id, userId: self.userId)
    }
}
