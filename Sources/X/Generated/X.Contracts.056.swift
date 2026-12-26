public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat.Conversations.Item {
    public struct Invite: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Chat.Conversations.Item {
    public var invite: X.Path.Chat.Conversations.Item.Invite { .init(contract: contract, id: id) }
}

extension X.Path.Chat.Conversations.Item.Invite {
    public func create(
        actionSignatures: [X.EnableChatGroupInviteActionSignatures]? = nil,
        affiliateUserId: String? = nil,
        decryptedAvatarUrl: String? = nil,
        decryptedTitle: String? = nil,
        inviteUrl: String? = nil,
        validityDurationMsec: String? = nil,
        validityExpiryTimestampMsec: String? = nil,
        welcomeMessage: String? = nil
    ) async throws(X.Failure) -> X.EnableChatGroupInviteResponse {
        try await self.contract.chat.conversations.invite.create(
            id: self.id,
            XContracts1.Chat.Conversations.Invite.Request.Create(
                actionSignatures: actionSignatures,
                affiliateUserId: affiliateUserId,
                decryptedAvatarUrl: decryptedAvatarUrl,
                decryptedTitle: decryptedTitle,
                inviteUrl: inviteUrl,
                validityDurationMsec: validityDurationMsec,
                validityExpiryTimestampMsec: validityExpiryTimestampMsec,
                welcomeMessage: welcomeMessage
            )
        ).body
    }

    public func createReply(
        actionSignatures: [X.EnableChatGroupInviteActionSignatures]? = nil,
        affiliateUserId: String? = nil,
        decryptedAvatarUrl: String? = nil,
        decryptedTitle: String? = nil,
        inviteUrl: String? = nil,
        validityDurationMsec: String? = nil,
        validityExpiryTimestampMsec: String? = nil,
        welcomeMessage: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Invite.Reply.CreateHeaders, X.EnableChatGroupInviteResponse> {
        try await self.contract.chat.conversations.invite.create(
            id: self.id,
            XContracts1.Chat.Conversations.Invite.Request.Create(
                actionSignatures: actionSignatures,
                affiliateUserId: affiliateUserId,
                decryptedAvatarUrl: decryptedAvatarUrl,
                decryptedTitle: decryptedTitle,
                inviteUrl: inviteUrl,
                validityDurationMsec: validityDurationMsec,
                validityExpiryTimestampMsec: validityExpiryTimestampMsec,
                welcomeMessage: welcomeMessage
            )
        )
    }
}
