public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat.Conversations.Item {
    public struct Admins: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Chat.Conversations.Item {
    public var admins: X.Path.Chat.Conversations.Item.Admins { .init(contract: contract, id: id) }
}

extension X.Path.Chat.Conversations.Item.Admins {
    public func add(userIds: [String], actionSignatures: [X.AddChatGroupAdminsActionSignatures]? = nil) async throws(X.Failure) -> X.AddChatGroupAdminsResponse {
        try await self.contract.chat.conversations.admins.add(id: self.id, XContracts1.Chat.Conversations.Admins.Request.Add(userIds: userIds, actionSignatures: actionSignatures)).body
    }

    public func addReply(
        userIds: [String],
        actionSignatures: [X.AddChatGroupAdminsActionSignatures]? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Admins.Reply.AddHeaders, X.AddChatGroupAdminsResponse> {
        try await self.contract.chat.conversations.admins.add(id: self.id, XContracts1.Chat.Conversations.Admins.Request.Add(userIds: userIds, actionSignatures: actionSignatures))
    }
}
