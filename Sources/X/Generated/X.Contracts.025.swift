public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Broadcasts.Chat.Moderators {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let userId: String
    }
}

extension X.Path.Broadcasts.Chat.Moderators {
    public func callAsFunction(_ userId: String) -> X.Path.Broadcasts.Chat.Moderators.Item { .init(contract: contract, userId: userId) }
}

extension X.Path.Broadcasts.Chat.Moderators.Item {
    public func delete() async throws(X.Failure) -> X.RemoveChatModeratorResponse { try await self.contract.broadcasts.chat.moderators.delete(userId: self.userId).body }

    public func deleteReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Chat.Moderators.Reply.DeleteHeaders, X.RemoveChatModeratorResponse> {
        try await self.contract.broadcasts.chat.moderators.delete(userId: self.userId)
    }
}
