public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat.Conversations.Item {
    public struct MessageTtl: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Chat.Conversations.Item {
    public var messageTtl: X.Path.Chat.Conversations.Item.MessageTtl { .init(contract: contract, id: id) }
}

extension X.Path.Chat.Conversations.Item.MessageTtl {
    public func replace(messageTtlMs: String, actionSignatures: [X.UpdateChatConversationMessageTtlActionSignatures]? = nil) async throws(X.Failure) -> X.UpdateChatConversationMessageTtlResponse {
        try await self.contract.chat.conversations.messageTtl.replace(
            id: self.id,
            XContracts1.Chat.Conversations.MessageTtl.Request.Replace(messageTtlMs: messageTtlMs, actionSignatures: actionSignatures)
        ).body
    }

    public func replaceReply(
        messageTtlMs: String,
        actionSignatures: [X.UpdateChatConversationMessageTtlActionSignatures]? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.MessageTtl.Reply.ReplaceHeaders, X.UpdateChatConversationMessageTtlResponse> {
        try await self.contract.chat.conversations.messageTtl.replace(
            id: self.id,
            XContracts1.Chat.Conversations.MessageTtl.Request.Replace(messageTtlMs: messageTtlMs, actionSignatures: actionSignatures)
        )
    }
}
