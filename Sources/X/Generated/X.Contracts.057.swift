public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat.Conversations.Item.Invite {
    public struct Disable: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Chat.Conversations.Item.Invite {
    public var disable: X.Path.Chat.Conversations.Item.Invite.Disable { .init(contract: contract, id: id) }
}

extension X.Path.Chat.Conversations.Item.Invite.Disable {
    public func create(actionSignatures: [X.DisableChatGroupInviteActionSignatures]? = nil) async throws(X.Failure) -> X.DisableChatGroupInviteResponse {
        try await self.contract.chat.conversations.invite.disable.create(id: self.id, XContracts1.Chat.Conversations.Invite.Disable.Request.Create(actionSignatures: actionSignatures)).body
    }

    public func createReply(
        actionSignatures: [X.DisableChatGroupInviteActionSignatures]? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Invite.Disable.Reply.CreateHeaders, X.DisableChatGroupInviteResponse> {
        try await self.contract.chat.conversations.invite.disable.create(id: self.id, XContracts1.Chat.Conversations.Invite.Disable.Request.Create(actionSignatures: actionSignatures))
    }
}
