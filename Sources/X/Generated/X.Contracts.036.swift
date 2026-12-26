public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Broadcasts.Item {
    public struct Message: Sendable {
        package let contract: XContracts.API
        package let id: String
        package let messageId: String
    }
}

extension X.Path.Broadcasts.Item {
    public func message(_ messageId: String) -> X.Path.Broadcasts.Item.Message { .init(contract: contract, id: id, messageId: messageId) }
}

extension X.Path.Broadcasts.Item.Message {
    public func delete() async throws(X.Failure) -> X.DeleteBroadcastChatMessageResponse { try await self.contract.broadcasts.chat.delete(id: self.id, messageId: self.messageId).body }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Chat.Reply.DeleteHeaders, X.DeleteBroadcastChatMessageResponse> {
        try await self.contract.broadcasts.chat.delete(id: self.id, messageId: self.messageId)
    }
}
