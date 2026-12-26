public import Form
public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Chat.Conversations.Item {
    public struct Keys: Sendable {
        package let contract: XContracts.API
        package let id: String
    }
}

extension X.Path.Chat.Conversations.Item {
    public var keys: X.Path.Chat.Conversations.Item.Keys { .init(contract: contract, id: id) }
}

extension X.Path.Chat.Conversations.Item.Keys {
    public func get(
        keyVersions: X.Joined<String>? = nil,
        chatConversationKeyFields: X.Joined<XContracts1.Chat.Conversations.Keys.Request.GetQuery.ChatConversationKeyFields>? = nil
    ) async throws(X.Failure) -> X.GetChatConversationKeysResponse {
        try await self.contract.chat.conversations.keys.get(
            id: self.id,
            XContracts1.Chat.Conversations.Keys.Request.GetQuery(keyVersions: keyVersions, chatConversationKeyFields: chatConversationKeyFields)
        ).body
    }

    public func create(
        conversationKeyVersion: String,
        conversationParticipantKeys: [X.AddConversationKeysConversationParticipantKeys],
        actionSignatures: [X.AddConversationKeysActionSignatures]? = nil,
        base64EncodedKeyRotation: String? = nil,
        connectedAppConversationKeys: [X.AddConversationKeysConnectedAppConversationKeys]? = nil
    ) async throws(X.Failure) -> X.AddConversationKeysResponse {
        try await self.contract.chat.conversations.keys.create(
            id: self.id,
            XContracts1.Chat.Conversations.Keys.Request.Create(
                conversationKeyVersion: conversationKeyVersion,
                conversationParticipantKeys: conversationParticipantKeys,
                actionSignatures: actionSignatures,
                base64EncodedKeyRotation: base64EncodedKeyRotation,
                connectedAppConversationKeys: connectedAppConversationKeys
            )
        ).body
    }

    public func getReply(
        keyVersions: X.Joined<String>? = nil,
        chatConversationKeyFields: X.Joined<XContracts1.Chat.Conversations.Keys.Request.GetQuery.ChatConversationKeyFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Keys.Reply.GetHeaders, X.GetChatConversationKeysResponse> {
        try await self.contract.chat.conversations.keys.get(
            id: self.id,
            XContracts1.Chat.Conversations.Keys.Request.GetQuery(keyVersions: keyVersions, chatConversationKeyFields: chatConversationKeyFields)
        )
    }

    public func createReply(
        conversationKeyVersion: String,
        conversationParticipantKeys: [X.AddConversationKeysConversationParticipantKeys],
        actionSignatures: [X.AddConversationKeysActionSignatures]? = nil,
        base64EncodedKeyRotation: String? = nil,
        connectedAppConversationKeys: [X.AddConversationKeysConnectedAppConversationKeys]? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Chat.Conversations.Keys.Reply.CreateHeaders, X.AddConversationKeysResponse> {
        try await self.contract.chat.conversations.keys.create(
            id: self.id,
            XContracts1.Chat.Conversations.Keys.Request.Create(
                conversationKeyVersion: conversationKeyVersion,
                conversationParticipantKeys: conversationParticipantKeys,
                actionSignatures: actionSignatures,
                base64EncodedKeyRotation: base64EncodedKeyRotation,
                connectedAppConversationKeys: connectedAppConversationKeys
            )
        )
    }
}
