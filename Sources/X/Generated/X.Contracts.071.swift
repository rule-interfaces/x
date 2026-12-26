public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat.Conversations.Item {
    public struct Token: Sendable {
        package let contract: XContracts.API
        package let id: String
        package let token: String
    }
}

extension X.Path.Chat.Conversations.Item {
    public func token(_ token: String) -> X.Path.Chat.Conversations.Item.Token { .init(contract: contract, id: id, token: token) }
}

extension X.Path.Chat.Conversations.Item.Token {
    public func get(chatGroupInviteFields: X.Joined<XContracts1.Chat.Conversations.Invites.Request.GetQuery.ChatGroupInviteFields>? = nil) async throws(X.Failure) -> X.GetChatGroupInviteResponse {
        try await self.contract.chat.conversations.invites.get(
            id: self.id,
            token: self.token,
            XContracts1.Chat.Conversations.Invites.Request.GetQuery(chatGroupInviteFields: chatGroupInviteFields)
        ).body
    }

    public func getReply(
        chatGroupInviteFields: X.Joined<XContracts1.Chat.Conversations.Invites.Request.GetQuery.ChatGroupInviteFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Invites.Reply.GetHeaders, X.GetChatGroupInviteResponse> {
        try await self.contract.chat.conversations.invites.get(id: self.id, token: self.token, XContracts1.Chat.Conversations.Invites.Request.GetQuery(chatGroupInviteFields: chatGroupInviteFields))
    }
}
