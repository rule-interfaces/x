public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat.Conversations.Item.MessageTtl {
    public struct Remove: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Chat.Conversations.Item.MessageTtl {
    public var remove: X.Path.Chat.Conversations.Item.MessageTtl.Remove { .init(contract: contract, id: id) }
}

extension X.Path.Chat.Conversations.Item.MessageTtl.Remove {
    public func create(actionSignatures: [X.DeleteChatConversationMessageTtlActionSignatures]? = nil) async throws(X.Failure) -> X.DeleteChatConversationMessageTtlResponse {
        try await self.contract.chat.conversations.messageTtl.remove.create(id: self.id, XContracts1.Chat.Conversations.MessageTtl.Remove.Request.Create(actionSignatures: actionSignatures)).body
    }

    public func createReply(
        actionSignatures: [X.DeleteChatConversationMessageTtlActionSignatures]? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.MessageTtl.Remove.Reply.CreateHeaders, X.DeleteChatConversationMessageTtlResponse> {
        try await self.contract.chat.conversations.messageTtl.remove.create(id: self.id, XContracts1.Chat.Conversations.MessageTtl.Remove.Request.Create(actionSignatures: actionSignatures))
    }
}
