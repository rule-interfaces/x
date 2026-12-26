public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Broadcasts.Item.Chat {
    public struct Mutes: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Broadcasts.Item.Chat {
    public var mutes: X.Path.Broadcasts.Item.Chat.Mutes { .init(contract: contract, id: id) }
}

extension X.Path.Broadcasts.Item.Chat.Mutes {
    public func create(userId: String, endAtMs: String? = nil, messageId: String? = nil) async throws(X.Failure) -> X.MuteBroadcastChatUserResponse {
        try await self.contract.broadcasts.chat.mutes.create(id: self.id, XContracts1.Broadcasts.Chat.Mutes.Request.CreateId(userId: userId, endAtMs: endAtMs, messageId: messageId)).body
    }

    public func createReply(
        userId: String,
        endAtMs: String? = nil,
        messageId: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Chat.Mutes.Reply.CreateIdHeaders, X.MuteBroadcastChatUserResponse> {
        try await self.contract.broadcasts.chat.mutes.create(id: self.id, XContracts1.Broadcasts.Chat.Mutes.Request.CreateId(userId: userId, endAtMs: endAtMs, messageId: messageId))
    }
}
