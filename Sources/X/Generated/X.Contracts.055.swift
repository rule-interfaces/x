public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat.Conversations.Item {
    public struct Events: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Chat.Conversations.Item {
    public var events: X.Path.Chat.Conversations.Item.Events { .init(contract: contract, id: id) }
}

extension X.Path.Chat.Conversations.Item.Events {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        chatMessageEventFields: X.Joined<XContracts1.Chat.Conversations.Events.Request.GetQuery.ChatMessageEventFields>? = nil
    ) async throws(X.Failure) -> X.GetChatConversationEventsResponse {
        try await self.contract.chat.conversations.events.get(
            id: self.id,
            XContracts1.Chat.Conversations.Events.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, chatMessageEventFields: chatMessageEventFields)
        ).body
    }

    public func getReply(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        chatMessageEventFields: X.Joined<XContracts1.Chat.Conversations.Events.Request.GetQuery.ChatMessageEventFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Events.Reply.GetHeaders, X.GetChatConversationEventsResponse> {
        try await self.contract.chat.conversations.events.get(
            id: self.id,
            XContracts1.Chat.Conversations.Events.Request.GetQuery(maxResults: maxResults, paginationToken: paginationToken, chatMessageEventFields: chatMessageEventFields)
        )
    }
}
