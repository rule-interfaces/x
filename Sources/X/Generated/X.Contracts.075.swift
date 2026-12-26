public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat {
    public struct MessageRequests: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Chat {
    public var messageRequests: X.Path.Chat.MessageRequests { .init(contract: contract) }
}

extension X.Path.Chat.MessageRequests {
    public func get(
        inboxType: XContracts1.Chat.MessageRequests.Request.GetQuery.InboxType? = nil,
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        chatMessageRequestFields: X.Joined<XContracts1.Chat.MessageRequests.Request.GetQuery.ChatMessageRequestFields>? = nil
    ) async throws(X.Failure) -> X.GetChatMessageRequestsResponse {
        try await self.contract.chat.messageRequests.get(
            XContracts1.Chat.MessageRequests.Request.GetQuery(inboxType: inboxType, maxResults: maxResults, paginationToken: paginationToken, chatMessageRequestFields: chatMessageRequestFields)
        ).body
    }

    public func getReply(
        inboxType: XContracts1.Chat.MessageRequests.Request.GetQuery.InboxType? = nil,
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        chatMessageRequestFields: X.Joined<XContracts1.Chat.MessageRequests.Request.GetQuery.ChatMessageRequestFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.MessageRequests.Reply.GetQueryHeaders, X.GetChatMessageRequestsResponse> {
        try await self.contract.chat.messageRequests.get(
            XContracts1.Chat.MessageRequests.Request.GetQuery(inboxType: inboxType, maxResults: maxResults, paginationToken: paginationToken, chatMessageRequestFields: chatMessageRequestFields)
        )
    }
}
