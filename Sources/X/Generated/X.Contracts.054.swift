public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat.Conversations.Item {
    public struct Archive: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Chat.Conversations.Item {
    public var archive: X.Path.Chat.Conversations.Item.Archive { .init(contract: contract, id: id) }
}

extension X.Path.Chat.Conversations.Item.Archive {
    public func create(actionSignatures: [X.ArchiveChatConversationActionSignatures]? = nil) async throws(X.Failure) -> X.ArchiveChatConversationResponse {
        try await self.contract.chat.conversations.archive.create(id: self.id, XContracts1.Chat.Conversations.Archive.Request.Create(actionSignatures: actionSignatures)).body
    }

    public func delete(actionSignatures: [X.UnarchiveChatConversationLegacyActionSignatures]? = nil) async throws(X.Failure) -> X.UnarchiveChatConversationLegacyResponse {
        try await self.contract.chat.conversations.archive.delete(id: self.id, XContracts1.Chat.Conversations.Archive.Request.Delete(actionSignatures: actionSignatures)).body
    }

    public func createReply(
        actionSignatures: [X.ArchiveChatConversationActionSignatures]? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Archive.Reply.CreateHeaders, X.ArchiveChatConversationResponse> {
        try await self.contract.chat.conversations.archive.create(id: self.id, XContracts1.Chat.Conversations.Archive.Request.Create(actionSignatures: actionSignatures))
    }

    public func deleteReply(
        actionSignatures: [X.UnarchiveChatConversationLegacyActionSignatures]? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Archive.Reply.DeleteHeaders, X.UnarchiveChatConversationLegacyResponse> {
        try await self.contract.chat.conversations.archive.delete(id: self.id, XContracts1.Chat.Conversations.Archive.Request.Delete(actionSignatures: actionSignatures))
    }
}
