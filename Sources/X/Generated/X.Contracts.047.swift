public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat.Conversations {
    public struct Group: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Chat.Conversations {
    public var group: X.Path.Chat.Conversations.Group { .init(contract: contract) }
}

extension X.Path.Chat.Conversations.Group {
    public func create(
        conversationId: String,
        conversationKeyVersion: String,
        conversationParticipantKeys: [X.CreateChatConversationConversationParticipantKeys],
        groupMembers: [String],
        actionSignatures: [X.CreateChatConversationActionSignatures]? = nil,
        base64EncodedKeyRotation: String? = nil,
        groupAdmins: [String]? = nil,
        groupAvatarUrl: String? = nil,
        groupDescription: String? = nil,
        groupName: String? = nil,
        ttlMsec: String? = nil
    ) async throws(X.Failure) -> X.CreateChatConversationResponse {
        try await self.contract.chat.conversations.group.create(
            XContracts1.Chat.Conversations.Group.Request.Create(
                conversationId: conversationId,
                conversationKeyVersion: conversationKeyVersion,
                conversationParticipantKeys: conversationParticipantKeys,
                groupMembers: groupMembers,
                actionSignatures: actionSignatures,
                base64EncodedKeyRotation: base64EncodedKeyRotation,
                groupAdmins: groupAdmins,
                groupAvatarUrl: groupAvatarUrl,
                groupDescription: groupDescription,
                groupName: groupName,
                ttlMsec: ttlMsec
            )
        ).body
    }

    public func createReply(
        conversationId: String,
        conversationKeyVersion: String,
        conversationParticipantKeys: [X.CreateChatConversationConversationParticipantKeys],
        groupMembers: [String],
        actionSignatures: [X.CreateChatConversationActionSignatures]? = nil,
        base64EncodedKeyRotation: String? = nil,
        groupAdmins: [String]? = nil,
        groupAvatarUrl: String? = nil,
        groupDescription: String? = nil,
        groupName: String? = nil,
        ttlMsec: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Group.Reply.CreateHeaders, X.CreateChatConversationResponse> {
        try await self.contract.chat.conversations.group.create(
            XContracts1.Chat.Conversations.Group.Request.Create(
                conversationId: conversationId,
                conversationKeyVersion: conversationKeyVersion,
                conversationParticipantKeys: conversationParticipantKeys,
                groupMembers: groupMembers,
                actionSignatures: actionSignatures,
                base64EncodedKeyRotation: base64EncodedKeyRotation,
                groupAdmins: groupAdmins,
                groupAvatarUrl: groupAvatarUrl,
                groupDescription: groupDescription,
                groupName: groupName,
                ttlMsec: ttlMsec
            )
        )
    }
}
