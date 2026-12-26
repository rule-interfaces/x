public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat.Conversations.Item.Messages {
    public struct Delete: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Chat.Conversations.Item.Messages {
    public var delete: X.Path.Chat.Conversations.Item.Messages.Delete { .init(contract: contract, id: id) }
}

extension X.Path.Chat.Conversations.Item.Messages.Delete {
    public func create(
        actionSignatures: [X.DeleteChatMessagesActionSignatures],
        deleteMessageAction: XContracts1.Chat.Conversations.Messages.Delete.Request.Create.DeleteMessageAction,
        sequenceIds: [String],
        mediaHashKeys: [String]? = nil
    ) async throws(X.Failure) -> X.DeleteChatMessagesResponse {
        try await self.contract.chat.conversations.messages.delete.create(
            id: self.id,
            XContracts1.Chat.Conversations.Messages.Delete.Request.Create(
                actionSignatures: actionSignatures,
                deleteMessageAction: deleteMessageAction,
                sequenceIds: sequenceIds,
                mediaHashKeys: mediaHashKeys
            )
        ).body
    }

    public func createReply(
        actionSignatures: [X.DeleteChatMessagesActionSignatures],
        deleteMessageAction: XContracts1.Chat.Conversations.Messages.Delete.Request.Create.DeleteMessageAction,
        sequenceIds: [String],
        mediaHashKeys: [String]? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Messages.Delete.Reply.CreateHeaders, X.DeleteChatMessagesResponse> {
        try await self.contract.chat.conversations.messages.delete.create(
            id: self.id,
            XContracts1.Chat.Conversations.Messages.Delete.Request.Create(
                actionSignatures: actionSignatures,
                deleteMessageAction: deleteMessageAction,
                sequenceIds: sequenceIds,
                mediaHashKeys: mediaHashKeys
            )
        )
    }
}
