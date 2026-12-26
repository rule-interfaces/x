public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat.MessageRequests {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Chat.MessageRequests {
    public func callAsFunction(_ id: String) -> X.Path.Chat.MessageRequests.Item { .init(contract: contract, id: id) }
}

extension X.Path.Chat.MessageRequests.Item {
    public func get(
        chatMessageRequestDetailFields: X.Joined<XContracts1.Chat.MessageRequests.Request.GetIdQuery.ChatMessageRequestDetailFields>? = nil
    ) async throws(X.Failure) -> X.GetChatMessageRequestResponse {
        try await self.contract.chat.messageRequests.get(id: self.id, XContracts1.Chat.MessageRequests.Request.GetIdQuery(chatMessageRequestDetailFields: chatMessageRequestDetailFields)).body
    }

    public func accept() async throws(X.Failure) -> X.AcceptChatMessageRequestResponse { try await self.contract.chat.messageRequests.accept(id: self.id).body }

    public func getReply(
        chatMessageRequestDetailFields: X.Joined<XContracts1.Chat.MessageRequests.Request.GetIdQuery.ChatMessageRequestDetailFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.MessageRequests.Reply.GetIdHeaders, X.GetChatMessageRequestResponse> {
        try await self.contract.chat.messageRequests.get(id: self.id, XContracts1.Chat.MessageRequests.Request.GetIdQuery(chatMessageRequestDetailFields: chatMessageRequestDetailFields))
    }

    public func acceptReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.MessageRequests.Reply.AcceptHeaders, X.AcceptChatMessageRequestResponse> {
        try await self.contract.chat.messageRequests.accept(id: self.id)
    }
}
