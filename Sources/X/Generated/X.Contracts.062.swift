public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat.Conversations.Item {
    public struct Members: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Chat.Conversations.Item {
    public var members: X.Path.Chat.Conversations.Item.Members { .init(contract: contract, id: id) }
}

extension X.Path.Chat.Conversations.Item.Members {
    public func add(
        userIds: [String],
        actionSignatures: [X.AddChatGroupMembersActionSignatures]? = nil,
        conversationKeyVersion: String? = nil,
        conversationParticipantKeys: [X.AddChatGroupMembersConversationParticipantKeys]? = nil,
        encryptedAvatarUrl: String? = nil,
        encryptedDescription: String? = nil,
        encryptedTitle: String? = nil
    ) async throws(X.Failure) -> X.AddChatGroupMembersResponse {
        try await self.contract.chat.conversations.members.add(
            id: self.id,
            XContracts1.Chat.Conversations.Members.Request.Add(
                userIds: userIds,
                actionSignatures: actionSignatures,
                conversationKeyVersion: conversationKeyVersion,
                conversationParticipantKeys: conversationParticipantKeys,
                encryptedAvatarUrl: encryptedAvatarUrl,
                encryptedDescription: encryptedDescription,
                encryptedTitle: encryptedTitle
            )
        ).body
    }

    public func addReply(
        userIds: [String],
        actionSignatures: [X.AddChatGroupMembersActionSignatures]? = nil,
        conversationKeyVersion: String? = nil,
        conversationParticipantKeys: [X.AddChatGroupMembersConversationParticipantKeys]? = nil,
        encryptedAvatarUrl: String? = nil,
        encryptedDescription: String? = nil,
        encryptedTitle: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Members.Reply.AddHeaders, X.AddChatGroupMembersResponse> {
        try await self.contract.chat.conversations.members.add(
            id: self.id,
            XContracts1.Chat.Conversations.Members.Request.Add(
                userIds: userIds,
                actionSignatures: actionSignatures,
                conversationKeyVersion: conversationKeyVersion,
                conversationParticipantKeys: conversationParticipantKeys,
                encryptedAvatarUrl: encryptedAvatarUrl,
                encryptedDescription: encryptedDescription,
                encryptedTitle: encryptedTitle
            )
        )
    }
}
