public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat.Conversations {
    public struct Item: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Chat.Conversations {
    public func callAsFunction(_ id: String) -> X.Path.Chat.Conversations.Item { .init(contract: contract, id: id) }
}

extension X.Path.Chat.Conversations.Item {
    public func get(
        chatConversationFields: X.Joined<XContracts1.Chat.Conversations.Request.GetIdQuery.ChatConversationFields>? = nil,
        expansions: X.Joined<XContracts1.Chat.Conversations.Request.GetIdQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts1.Chat.Conversations.Request.GetIdQuery.UserFields>? = nil
    ) async throws(X.Failure) -> X.GetChatConversationResponse {
        try await self.contract.chat.conversations.get(
            id: self.id,
            XContracts1.Chat.Conversations.Request.GetIdQuery(chatConversationFields: chatConversationFields, expansions: expansions, userFields: userFields)
        ).body
    }

    public func replace(
        conversationKeyVersion: String,
        modifiedFields: [XContracts1.Chat.Conversations.Request.Replace.ModifiedFields],
        actionSignatures: [X.UpdateChatGroupActionSignatures]? = nil,
        base64EncodedKeyRotation: String? = nil,
        conversationParticipantKeys: [X.UpdateChatGroupConversationParticipantKeys]? = nil,
        groupAvatarUrl: String? = nil,
        groupDescription: String? = nil,
        groupName: String? = nil,
        rotatedPmkBundle: [X.UpdateChatGroupRotatedPmkBundle]? = nil
    ) async throws(X.Failure) -> X.UpdateChatGroupResponse {
        try await self.contract.chat.conversations.replace(
            id: self.id,
            XContracts1.Chat.Conversations.Request.Replace(
                conversationKeyVersion: conversationKeyVersion,
                modifiedFields: modifiedFields,
                actionSignatures: actionSignatures,
                base64EncodedKeyRotation: base64EncodedKeyRotation,
                conversationParticipantKeys: conversationParticipantKeys,
                groupAvatarUrl: groupAvatarUrl,
                groupDescription: groupDescription,
                groupName: groupName,
                rotatedPmkBundle: rotatedPmkBundle
            )
        ).body
    }

    public func delete(actionSignatures: [X.DeleteChatConversationLegacyActionSignatures]? = nil) async throws(X.Failure) -> X.DeleteChatConversationLegacyResponse {
        try await self.contract.chat.conversations.delete(id: self.id, XContracts1.Chat.Conversations.Request.Delete(actionSignatures: actionSignatures)).body
    }

    public func deleteId(actionSignatures: [X.DeleteChatConversationActionSignatures]? = nil) async throws(X.Failure) -> X.DeleteChatConversationResponse {
        try await self.contract.chat.conversations.deleteId(id: self.id, XContracts1.Chat.Conversations.Request.DeleteId(actionSignatures: actionSignatures)).body
    }

    public func mute(actionSignatures: [X.MuteChatConversationActionSignatures]? = nil) async throws(X.Failure) -> X.MuteChatConversationResponse {
        try await self.contract.chat.conversations.mute(id: self.id, XContracts1.Chat.Conversations.Request.Mute(actionSignatures: actionSignatures)).body
    }

    public func read(actionSignatures: [X.MarkChatConversationReadActionSignatures]? = nil) async throws(X.Failure) -> X.MarkChatConversationReadResponse {
        try await self.contract.chat.conversations.read(id: self.id, XContracts1.Chat.Conversations.Request.Read(actionSignatures: actionSignatures)).body
    }

    public func typing() async throws(X.Failure) -> X.SendChatTypingIndicatorResponse { try await self.contract.chat.conversations.typing(id: self.id).body }

    public func unarchive(actionSignatures: [X.UnarchiveChatConversationActionSignatures]? = nil) async throws(X.Failure) -> X.UnarchiveChatConversationResponse {
        try await self.contract.chat.conversations.unarchive(id: self.id, XContracts1.Chat.Conversations.Request.Unarchive(actionSignatures: actionSignatures)).body
    }

    public func unmute(actionSignatures: [X.UnmuteChatConversationActionSignatures]? = nil) async throws(X.Failure) -> X.UnmuteChatConversationResponse {
        try await self.contract.chat.conversations.unmute(id: self.id, XContracts1.Chat.Conversations.Request.Unmute(actionSignatures: actionSignatures)).body
    }

    public func unread() async throws(X.Failure) -> X.MarkChatConversationUnreadResponse { try await self.contract.chat.conversations.unread(id: self.id).body }

    public func getReply(
        chatConversationFields: X.Joined<XContracts1.Chat.Conversations.Request.GetIdQuery.ChatConversationFields>? = nil,
        expansions: X.Joined<XContracts1.Chat.Conversations.Request.GetIdQuery.Expansions>? = nil,
        userFields: X.Joined<XContracts1.Chat.Conversations.Request.GetIdQuery.UserFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Reply.GetIdHeaders, X.GetChatConversationResponse> {
        try await self.contract.chat.conversations.get(
            id: self.id,
            XContracts1.Chat.Conversations.Request.GetIdQuery(chatConversationFields: chatConversationFields, expansions: expansions, userFields: userFields)
        )
    }

    public func replaceReply(
        conversationKeyVersion: String,
        modifiedFields: [XContracts1.Chat.Conversations.Request.Replace.ModifiedFields],
        actionSignatures: [X.UpdateChatGroupActionSignatures]? = nil,
        base64EncodedKeyRotation: String? = nil,
        conversationParticipantKeys: [X.UpdateChatGroupConversationParticipantKeys]? = nil,
        groupAvatarUrl: String? = nil,
        groupDescription: String? = nil,
        groupName: String? = nil,
        rotatedPmkBundle: [X.UpdateChatGroupRotatedPmkBundle]? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Reply.ReplaceHeaders, X.UpdateChatGroupResponse> {
        try await self.contract.chat.conversations.replace(
            id: self.id,
            XContracts1.Chat.Conversations.Request.Replace(
                conversationKeyVersion: conversationKeyVersion,
                modifiedFields: modifiedFields,
                actionSignatures: actionSignatures,
                base64EncodedKeyRotation: base64EncodedKeyRotation,
                conversationParticipantKeys: conversationParticipantKeys,
                groupAvatarUrl: groupAvatarUrl,
                groupDescription: groupDescription,
                groupName: groupName,
                rotatedPmkBundle: rotatedPmkBundle
            )
        )
    }

    public func deleteReply(
        actionSignatures: [X.DeleteChatConversationLegacyActionSignatures]? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Reply.DeleteHeaders, X.DeleteChatConversationLegacyResponse> {
        try await self.contract.chat.conversations.delete(id: self.id, XContracts1.Chat.Conversations.Request.Delete(actionSignatures: actionSignatures))
    }

    public func deleteIdReply(
        actionSignatures: [X.DeleteChatConversationActionSignatures]? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Reply.DeleteIdHeaders, X.DeleteChatConversationResponse> {
        try await self.contract.chat.conversations.deleteId(id: self.id, XContracts1.Chat.Conversations.Request.DeleteId(actionSignatures: actionSignatures))
    }

    public func muteReply(
        actionSignatures: [X.MuteChatConversationActionSignatures]? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Reply.MuteHeaders, X.MuteChatConversationResponse> {
        try await self.contract.chat.conversations.mute(id: self.id, XContracts1.Chat.Conversations.Request.Mute(actionSignatures: actionSignatures))
    }

    public func readReply(
        actionSignatures: [X.MarkChatConversationReadActionSignatures]? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Reply.ReadHeaders, X.MarkChatConversationReadResponse> {
        try await self.contract.chat.conversations.read(id: self.id, XContracts1.Chat.Conversations.Request.Read(actionSignatures: actionSignatures))
    }

    public func typingReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Reply.TypingHeaders, X.SendChatTypingIndicatorResponse> {
        try await self.contract.chat.conversations.typing(id: self.id)
    }

    public func unarchiveReply(
        actionSignatures: [X.UnarchiveChatConversationActionSignatures]? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Reply.UnarchiveHeaders, X.UnarchiveChatConversationResponse> {
        try await self.contract.chat.conversations.unarchive(id: self.id, XContracts1.Chat.Conversations.Request.Unarchive(actionSignatures: actionSignatures))
    }

    public func unmuteReply(
        actionSignatures: [X.UnmuteChatConversationActionSignatures]? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Reply.UnmuteHeaders, X.UnmuteChatConversationResponse> {
        try await self.contract.chat.conversations.unmute(id: self.id, XContracts1.Chat.Conversations.Request.Unmute(actionSignatures: actionSignatures))
    }

    public func unreadReply() async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Reply.UnreadHeaders, X.MarkChatConversationUnreadResponse> {
        try await self.contract.chat.conversations.unread(id: self.id)
    }
}
