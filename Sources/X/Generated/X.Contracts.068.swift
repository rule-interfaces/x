public import Form
public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat.Conversations.Item {
    public struct PinnedMessages: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Chat.Conversations.Item {
    public var pinnedMessages: X.Path.Chat.Conversations.Item.PinnedMessages { .init(contract: contract, id: id) }
}

extension X.Path.Chat.Conversations.Item.PinnedMessages {
    public func get(paginationToken: String? = nil, chatPinnedMessageFields: X.Joined<String>? = nil) async throws(X.Failure) -> X.GetChatConversationPinnedMessagesResponse {
        try await self.contract.chat.conversations.pinnedMessages.get(
            id: self.id,
            XContracts1.Chat.Conversations.PinnedMessages.Request.GetQuery(paginationToken: paginationToken, chatPinnedMessageFields: chatPinnedMessageFields)
        ).body
    }

    public func getReply(
        paginationToken: String? = nil,
        chatPinnedMessageFields: X.Joined<String>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.PinnedMessages.Reply.GetHeaders, X.GetChatConversationPinnedMessagesResponse> {
        try await self.contract.chat.conversations.pinnedMessages.get(
            id: self.id,
            XContracts1.Chat.Conversations.PinnedMessages.Request.GetQuery(paginationToken: paginationToken, chatPinnedMessageFields: chatPinnedMessageFields)
        )
    }
}
