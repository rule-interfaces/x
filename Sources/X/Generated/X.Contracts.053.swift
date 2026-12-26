public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat.Conversations.Item.Admins {
    public struct Remove: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Chat.Conversations.Item.Admins {
    public var remove: X.Path.Chat.Conversations.Item.Admins.Remove { .init(contract: contract, id: id) }
}

extension X.Path.Chat.Conversations.Item.Admins.Remove {
    public func create(userIds: [String], actionSignatures: [X.RemoveChatGroupAdminsActionSignatures]? = nil) async throws(X.Failure) -> X.RemoveChatGroupAdminsResponse {
        try await self.contract.chat.conversations.admins.remove.create(
            id: self.id,
            XContracts1.Chat.Conversations.Admins.Remove.Request.Create(userIds: userIds, actionSignatures: actionSignatures)
        ).body
    }

    public func createReply(
        userIds: [String],
        actionSignatures: [X.RemoveChatGroupAdminsActionSignatures]? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Admins.Remove.Reply.CreateHeaders, X.RemoveChatGroupAdminsResponse> {
        try await self.contract.chat.conversations.admins.remove.create(id: self.id, XContracts1.Chat.Conversations.Admins.Remove.Request.Create(userIds: userIds, actionSignatures: actionSignatures))
    }
}
