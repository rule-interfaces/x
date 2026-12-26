public import Form
public import HTTP
public import HTTP_Router_Reply
public import X_Contracts_1
public import X_Types
public import X_Types_1

extension X.Path.Broadcasts.Chat {
    public struct Mutes: Sendable {
        package let contract: XContracts.API
    }
}

extension X.Path.Broadcasts.Chat {
    public var mutes: X.Path.Broadcasts.Chat.Mutes { .init(contract: contract) }
}

extension X.Path.Broadcasts.Chat.Mutes {
    public func get(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        broadcastChatMuteFields: X.Joined<String>? = nil,
        expansions: X.Joined<String>? = nil,
        userFields: X.Joined<XContracts1.Broadcasts.Chat.Mutes.Request.GetQuery.UserFields>? = nil
    ) async throws(X.Failure) -> X.GetChatMutedUsersResponse {
        try await self.contract.broadcasts.chat.mutes.get(
            XContracts1.Broadcasts.Chat.Mutes.Request.GetQuery(
                maxResults: maxResults,
                paginationToken: paginationToken,
                broadcastChatMuteFields: broadcastChatMuteFields,
                expansions: expansions,
                userFields: userFields
            )
        ).body
    }

    public func create(userId: String, broadcastId: String? = nil, endAtMs: String? = nil, hostId: String? = nil, messageId: String? = nil) async throws(X.Failure) -> X.MuteChatUserResponse {
        try await self.contract.broadcasts.chat.mutes.create(
            XContracts1.Broadcasts.Chat.Mutes.Request.CreateRequest(userId: userId, broadcastId: broadcastId, endAtMs: endAtMs, hostId: hostId, messageId: messageId)
        ).body
    }

    public func getReply(
        maxResults: Int32? = nil,
        paginationToken: String? = nil,
        broadcastChatMuteFields: X.Joined<String>? = nil,
        expansions: X.Joined<String>? = nil,
        userFields: X.Joined<XContracts1.Broadcasts.Chat.Mutes.Request.GetQuery.UserFields>? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Chat.Mutes.Reply.GetHeaders, X.GetChatMutedUsersResponse> {
        try await self.contract.broadcasts.chat.mutes.get(
            XContracts1.Broadcasts.Chat.Mutes.Request.GetQuery(
                maxResults: maxResults,
                paginationToken: paginationToken,
                broadcastChatMuteFields: broadcastChatMuteFields,
                expansions: expansions,
                userFields: userFields
            )
        )
    }

    public func createReply(
        userId: String,
        broadcastId: String? = nil,
        endAtMs: String? = nil,
        hostId: String? = nil,
        messageId: String? = nil
    ) async throws(X.Failure) -> HTTP.Reply.Message<XContracts1.Broadcasts.Chat.Mutes.Reply.CreateRequestHeaders, X.MuteChatUserResponse> {
        try await self.contract.broadcasts.chat.mutes.create(
            XContracts1.Broadcasts.Chat.Mutes.Request.CreateRequest(userId: userId, broadcastId: broadcastId, endAtMs: endAtMs, hostId: hostId, messageId: messageId)
        )
    }
}
