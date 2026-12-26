public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat.Conversations.Item.Members {
    public struct Remove: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Chat.Conversations.Item.Members {
    public var remove: X.Path.Chat.Conversations.Item.Members.Remove { .init(contract: contract, id: id) }
}

extension X.Path.Chat.Conversations.Item.Members.Remove {
    public func create(
        userIds: [String],
        actionSignatures: [X.RemoveChatGroupMembersActionSignatures]? = nil,
        groupKeyRotationData: X.RemoveChatGroupMembersGroupKeyRotationData? = nil
    ) async throws(X.Failure) -> X.RemoveChatGroupMembersResponse {
        try await self.contract.chat.conversations.members.remove.create(
            id: self.id,
            XContracts1.Chat.Conversations.Members.Remove.Request.Create(userIds: userIds, actionSignatures: actionSignatures, groupKeyRotationData: groupKeyRotationData)
        ).body
    }

    public func createReply(
        userIds: [String],
        actionSignatures: [X.RemoveChatGroupMembersActionSignatures]? = nil,
        groupKeyRotationData: X.RemoveChatGroupMembersGroupKeyRotationData? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Members.Remove.Reply.CreateHeaders, X.RemoveChatGroupMembersResponse> {
        try await self.contract.chat.conversations.members.remove.create(
            id: self.id,
            XContracts1.Chat.Conversations.Members.Remove.Request.Create(userIds: userIds, actionSignatures: actionSignatures, groupKeyRotationData: groupKeyRotationData)
        )
    }
}
